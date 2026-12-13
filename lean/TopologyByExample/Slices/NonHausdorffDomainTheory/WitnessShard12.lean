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
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofinitePointExamples
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.Pseudocircle
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.KCSquare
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp3 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp23 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp30 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp31 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp34 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp35 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp37 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp38 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp43 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp44 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))
private noncomputable abbrev sp46 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp48 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp49 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp51 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp52 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp53 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp55 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp57 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp59 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp60 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp61 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp63 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)
private noncomputable abbrev sp64 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp66 := (PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp67 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp68 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp69 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp70 := (TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp71 := (ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp72 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp73 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp74 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp75 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp76 := (TopologyByExample.Pseudocircle) × (ℚ)
private noncomputable abbrev sp77 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp78 := (TopologyByExample.Telophase) × (ℚ)
private noncomputable abbrev sp79 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp80 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp81 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : TopologyByExample.TDSpace (sp41) :=
  propLogic52 _ _ _ Shared02.fact1390 Shared01.fact1700 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp41)) :=
  propLogic51 _ _ _ Shared01.fact1710 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1244 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1253 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp41) :=
  propLogic52 _ _ _ Shared02.fact1383 Shared01.fact1695 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1254 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1249 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1233 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1247 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1234 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1236 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp41)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : ¬(PrespectralSpace (sp41)) :=
  propLogic49 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1237 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1246 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1255 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1242 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : Countable (sp41) :=
  propLogic52 _ _ _ Shared03.fact666 Shared00.fact1240 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1243 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1248 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp41)) :=
  propLogic51 _ _ _ Shared00.fact1235 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp41) :=
  propLogic52 _ _ _ Shared03.fact695 Shared01.fact1704 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp40) :=
  propLogic52 _ _ _ Shared02.fact1390 Shared03.fact312 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : ¬(T1Space (sp40)) :=
  propLogic51 _ _ _ Shared01.fact938 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic51 _ _ _ Shared01.fact935 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(T2Space (sp40)) :=
  propLogic51 _ _ _ Shared01.fact939 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact282 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact320 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact306 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic51 _ _ _ Shared03.fact252 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact300 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact255 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(CompactSpace (sp40)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp40)) :=
  propLogic49 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic52 _ _ _ Shared01.fact1268 Shared03.fact1508 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic49 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic51 _ _ _ Shared01.fact940 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(Finite (sp40)) :=
  propLogic51 _ _ _ Shared03.fact1716 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : Countable (sp40) :=
  propLogic52 _ _ _ Shared03.fact666 Shared03.fact279 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp40)) :=
  propLogic51 _ _ _ Shared03.fact288 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp40)) :=
  propLogic51 _ _ _ Shared03.fact303 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(BaireSpace (sp40)) :=
  propLogic51 _ _ _ Shared01.fact926 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : T0Space (sp40) :=
  propLogic52 _ _ _ Shared03.fact695 Shared03.fact315 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp44) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared03.fact718 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact49 : ¬(T1Space (sp44)) :=
  propLogic44 _ _ _ Shared03.fact720 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact713 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact51 : ¬(T2Space (sp44)) :=
  propLogic44 _ _ _ Shared03.fact721 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : TopologyByExample.DSpace (sp44) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared03.fact710 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact722 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact717 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic44 _ _ _ Shared03.fact700 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact715 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact701 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact704 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : ¬(CompactSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact62 : ¬(PrespectralSpace (sp44)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact63 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared03.fact706 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact66 : ¬(Finite (sp44)) :=
  propLogic44 _ _ _ Shared03.fact711 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact67 : Countable (sp44) :=
  propLogic55 _ _ _ Shared03.fact666 Shared03.fact709 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact68 : ¬(FirstCountableTopology (sp44)) :=
  propLogic44 _ _ _ Shared03.fact712 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact69 : ¬(SecondCountableTopology (sp44)) :=
  propLogic44 _ _ _ Shared03.fact716 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact70 : ¬(BaireSpace (sp44)) :=
  propLogic44 _ _ _ Shared03.fact703 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact71 : T0Space (sp44) :=
  propLogic55 _ _ _ Shared03.fact695 Shared03.fact719 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact72 : TopologyByExample.TDSpace (sp71) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared03.fact166 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact73 : T1Space (sp71) :=
  propLogic55 _ _ _ Shared03.fact675 Shared03.fact141 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic44 _ _ _ Shared02.fact1552 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact75 : ¬(T2Space (sp71)) :=
  propLogic44 _ _ _ Shared01.fact917 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact76 : TopologyByExample.DSpace (sp71) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared03.fact142 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact77 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact161 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact162 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact79 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic44 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact155 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact109 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact108 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(CompactSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(PrespectralSpace (sp71)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared03.fact705 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic44 _ _ _ Shared01.fact923 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(Finite (sp71)) :=
  propLogic44 _ _ _ Shared03.fact145 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : Countable (sp71) :=
  propLogic55 _ _ _ Shared03.fact666 Shared03.fact278 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(FirstCountableTopology (sp71)) :=
  propLogic44 _ _ _ Shared03.fact102 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(SecondCountableTopology (sp71)) :=
  propLogic44 _ _ _ Shared03.fact158 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(BaireSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact702 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : T0Space (sp71) :=
  propLogic55 _ _ _ Shared03.fact695 Shared03.fact170 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1761 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact97 : ¬(T1Space (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1307 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact99 : ¬(T2Space (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1308 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact100 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact811 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1474 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1469 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact103 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1729 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact104 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact818 Shared03.fact1775 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1732 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact106 : TopologyByExample.CSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact801 Shared00.fact1275 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact107 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact803 Shared00.fact1283 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact108 : ¬(CompactSpace (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1279 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact109 : LocallyCompactSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact802 Shared00.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact110 : ¬(PrespectralSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1731 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact111 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact1768 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1295 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1310 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact114 : ¬(Finite (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1289 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact115 : ¬(Countable (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1285 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact116 : FirstCountableTopology (sp36) :=
  propLogic52 _ _ _ Shared03.fact1461 Shared03.fact1772 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact117 : ¬(SecondCountableTopology (sp36)) :=
  propLogic51 _ _ _ Shared03.fact1778 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact118 : ¬(BaireSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1468 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact119 : T0Space (sp36) :=
  propLogic52 _ _ _ Shared03.fact831 Shared03.fact1782 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact120 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic18 _ _ fact96 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nonempty TopologyByExample.RealScottSpace := by
  have h245 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (sp36) := by
  have h246 : Nonempty TopologyByExample.RealScottSpace := condition121
  let : Nonempty TopologyByExample.RealScottSpace := h246
  have h244 : Nonempty (sp36) := inferInstance
  exact h244
private theorem fact123 : ¬(T1Space (sp12)) :=
  have _h247 : Nonempty (sp36) := condition122
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h250 : Nonempty (sp36) := condition122
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact125 : ¬(T2Space (sp12)) :=
  have _h253 : Nonempty (sp36) := condition122
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact126 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic18 _ _ fact100 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ fact101 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ fact102 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic18 _ _ fact103 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact130 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic16 _ _ fact104 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic18 _ _ fact105 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact132 : TopologyByExample.CSpace (sp12) :=
  propLogic16 _ _ fact106 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact133 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic16 _ _ fact107 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact134 : CompactSpace (sp12) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact135 : LocallyCompactSpace (sp12) :=
  propLogic16 _ _ fact109 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact136 : ¬(PrespectralSpace (sp12)) :=
  propLogic18 _ _ fact110 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic18 _ _ fact111 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic18 _ _ fact112 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h282 : Nonempty (sp36) := condition122
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact140 : ¬(Finite (sp12)) :=
  propLogic18 _ _ fact114 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact141 : ¬(Countable (sp12)) :=
  propLogic18 _ _ fact115 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact142 : FirstCountableTopology (sp12) :=
  propLogic16 _ _ fact116 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact143 : ¬(SecondCountableTopology (sp12)) :=
  propLogic18 _ _ fact117 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact144 : ¬(BaireSpace (sp12)) :=
  propLogic18 _ _ fact118 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact145 : T0Space (sp12) :=
  propLogic16 _ _ fact119 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact146 : TopologyByExample.TDSpace (sp79) :=
  propLogic2 _ _ Shared02.fact1390 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact147 : TopologyByExample.TDSpace (sp43) :=
  propLogic87 _ _ _ Shared03.fact424 fact146 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact148 : ¬(T1Space (sp43)) :=
  propLogic50 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact421 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact150 : ¬(T2Space (sp43)) :=
  propLogic50 _ _ _ Shared03.fact426 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact151 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact152 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact153 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact154 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic10 _ _ Shared01.fact1261 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact155 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic53 _ _ _ fact154 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact156 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact157 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic10 _ _ Shared01.fact1263 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact158 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic53 _ _ _ fact157 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact159 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic10 _ _ Shared01.fact1262 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic53 _ _ _ fact159 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact161 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic10 _ _ Shared03.fact678 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact162 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic53 _ _ _ fact161 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact163 : CompactSpace (sp79) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact164 : CompactSpace (sp43) :=
  propLogic87 _ _ _ Shared03.fact408 fact163 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact165 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic10 _ _ Shared03.fact659 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact166 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic53 _ _ _ fact165 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact167 : ¬(PrespectralSpace (sp79)) :=
  propLogic10 _ _ Shared02.fact436 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact168 : ¬(PrespectralSpace (sp43)) :=
  propLogic53 _ _ _ fact167 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact169 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic2 _ _ Shared01.fact1268 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact170 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic87 _ _ _ Shared03.fact407 fact169 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic10 _ _ Shared03.fact689 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic53 _ _ _ fact171 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact173 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact429 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact174 : ¬(Finite (sp43)) :=
  propLogic50 _ _ _ Shared03.fact416 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact175 : ¬(Countable (sp43)) :=
  propLogic50 _ _ _ Shared03.fact413 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact176 : FirstCountableTopology (sp79) :=
  propLogic2 _ _ Shared03.fact686 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact177 : FirstCountableTopology (sp43) :=
  propLogic87 _ _ _ Shared03.fact417 fact176 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact178 : ¬(SecondCountableTopology (sp43)) :=
  propLogic50 _ _ _ Shared03.fact422 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact179 : ¬(BaireSpace (sp79)) :=
  propLogic10 _ _ Shared03.fact670 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact180 : ¬(BaireSpace (sp43)) :=
  propLogic53 _ _ _ fact179 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact181 : T0Space (sp79) :=
  propLogic2 _ _ Shared03.fact695 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact182 : T0Space (sp43) :=
  propLogic87 _ _ _ Shared03.fact419 fact181 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp79)))
private theorem fact183 : TopologyByExample.TDSpace (sp81) :=
  propLogic35 _ _ _ Shared02.fact1390 Shared01.fact567 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact184 : T1Space (sp81) :=
  propLogic35 _ _ _ Shared03.fact675 Shared03.fact1376 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact185 : T2Space (sp81) :=
  propLogic35 _ _ _ Shared03.fact669 Shared03.fact1375 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact186 : TopologyByExample.KCSpace (sp81) :=
  propLogic9 _ _ fact185 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp81)))
private theorem fact187 : TopologyByExample.DSpace (sp81) :=
  propLogic35 _ _ _ Shared02.fact1383 Shared03.fact1377 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact188 : TopologyByExample.WellFilteredSpace (sp81) :=
  propLogic35 _ _ _ Shared02.fact1398 Shared01.fact568 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact189 : TopologyByExample.SoberSpace (sp81) :=
  propLogic35 _ _ _ Shared03.fact677 Shared01.fact565 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition190 : Nonempty ℚ := by
  have h385 : Nonempty ℚ := inferInstance
  exact h385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition191 : Nonempty (WithDiscreteTopology ℝ) := by
  have h388 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h388
  have h389 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h388
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h389
  have h387 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h388
    let h_infinite := h389
    exact (inferInstance))
  exact h387
private theorem fact192 : ¬(AlexandrovDiscrete (sp81)) :=
  have _h386 : Nonempty ℚ := condition190
  have _h390 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic72 _ _ _ Shared01.fact1261 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact193 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  have _h393 : Nonempty ℚ := condition190
  have _h394 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic167 _ _ _ _ _ Shared01.fact1274 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact194 : ¬(TopologyByExample.BSpace (sp81)) :=
  have _h397 : Nonempty ℚ := condition190
  have _h398 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic72 _ _ _ Shared01.fact1263 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact195 : ¬(TopologyByExample.CSpace (sp81)) :=
  have _h401 : Nonempty ℚ := condition190
  have _h402 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic72 _ _ _ Shared01.fact1262 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact196 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  have _h405 : Nonempty ℚ := condition190
  have _h406 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic72 _ _ _ Shared03.fact678 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact197 : ¬(CompactSpace (sp81)) :=
  have _h409 : Nonempty ℚ := condition190
  have _h410 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic168 _ _ _ Shared03.fact1345 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact198 : ¬(LocallyCompactSpace (sp81)) :=
  have _h413 : Nonempty ℚ := condition190
  have _h414 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic169 _ _ _ Shared03.fact659 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact199 : ¬(PrespectralSpace (sp81)) :=
  have _h417 : Nonempty ℚ := condition190
  have _h418 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic72 _ _ _ Shared02.fact436 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact200 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic9 _ _ fact186 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp81)))
private theorem fact201 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  have _h423 : Nonempty ℚ := condition190
  have _h424 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic168 _ _ _ Shared03.fact1367 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact202 : ZeroDimensionalSpace (sp81) :=
  propLogic35 _ _ _ Shared01.fact1278 Shared03.fact1370 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact203 : ¬(Finite (sp81)) :=
  have _h429 : Nonempty ℚ := condition190
  have _h430 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic168 _ _ _ Shared03.fact1344 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact204 : ¬(Countable (sp81)) :=
  have _h433 : Nonempty ℚ := condition190
  have _h434 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic168 _ _ _ Shared03.fact1357 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact205 : FirstCountableTopology (sp81) :=
  propLogic35 _ _ _ Shared03.fact686 Shared03.fact1418 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact206 : ¬(SecondCountableTopology (sp81)) :=
  have _h439 : Nonempty ℚ := condition190
  propLogic15 _ _ Shared03.fact1382 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact207 : ¬(BaireSpace (sp81)) :=
  have _h442 : Nonempty ℚ := condition190
  have _h443 : Nonempty (WithDiscreteTopology ℝ) := condition191
  propLogic170 _ _ _ _ _ _ _ Shared03.fact670 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact208 : T0Space (sp81) :=
  propLogic35 _ _ _ Shared03.fact695 Shared03.fact1388 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1335 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp51)))
private theorem fact210 : ¬(T1Space (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1338 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp51)))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1331 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact212 : ¬(T2Space (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1339 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp51)))
private theorem fact213 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1329 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact214 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1340 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp51)))
private theorem fact215 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1333 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition216 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h464 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h464
private theorem fact217 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h463 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h465 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic44 _ _ _ Shared03.fact925 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact218 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic51 _ _ _ fact217 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp51)))
private theorem fact219 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h470 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h471 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic48 _ _ _ _ _ Shared03.fact958 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact220 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic51 _ _ _ fact219 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp51)))
private theorem fact221 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h476 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h477 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic44 _ _ _ Shared03.fact930 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact222 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic51 _ _ _ fact221 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact223 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h482 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h483 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic44 _ _ _ Shared03.fact929 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact224 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic51 _ _ _ fact223 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact225 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact226 : ¬(CompactSpace (sp51)) :=
  have _h490 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h491 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic41 _ _ _ Shared03.fact1738 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact227 : ¬(CompactSpace (sp46)) :=
  propLogic51 _ _ _ fact226 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact228 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact229 : ¬(PrespectralSpace (sp51)) :=
  have _h498 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h499 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic41 _ _ _ Shared03.fact1731 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact230 : ¬(PrespectralSpace (sp46)) :=
  propLogic51 _ _ _ fact229 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp51)))
private theorem fact231 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1319 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp51)))
private theorem fact232 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h506 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h507 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic44 _ _ _ Shared03.fact956 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact233 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic51 _ _ _ fact232 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp51)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h512 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h513 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic44 _ _ _ Shared03.fact923 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic51 _ _ _ fact234 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp51)))
private theorem fact236 : ¬(Finite (sp51)) :=
  have _h518 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h519 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic44 _ _ _ Shared03.fact948 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact237 : ¬(Finite (sp46)) :=
  propLogic51 _ _ _ fact236 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp51)))
private theorem fact238 : ¬(Countable (sp51)) :=
  have _h524 : Nonempty TopologyByExample.RealScottSpace := condition121
  have _h525 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  propLogic44 _ _ _ Shared03.fact945 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact239 : ¬(Countable (sp46)) :=
  propLogic51 _ _ _ fact238 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact240 : FirstCountableTopology (sp46) :=
  propLogic52 _ _ _ Shared03.fact686 Shared02.fact1330 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact241 : SecondCountableTopology (sp51) :=
  propLogic43 _ _ _ Shared03.fact1460 Shared03.fact950 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact242 : SecondCountableTopology (sp46) :=
  propLogic52 _ _ _ Shared02.fact45 fact241 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact243 : ¬(BaireSpace (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1318 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp51)))
private theorem fact244 : T0Space (sp46) :=
  propLogic52 _ _ _ Shared03.fact695 Shared02.fact1336 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp51)))
private theorem fact245 : TopologyByExample.TDSpace (sp57) :=
  propLogic52 _ _ _ Shared02.fact1390 Shared03.fact1199 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : ¬(T1Space (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1201 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1192 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(T2Space (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1202 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1187 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1203 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1198 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1177 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1196 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1178 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1181 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(CompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : ¬(PrespectralSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1184 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1182 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1194 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1204 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact263 : ¬(Finite (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1188 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : ¬(Countable (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1186 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact265 : FirstCountableTopology (sp57) :=
  propLogic52 _ _ _ Shared03.fact686 Shared03.fact1191 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact266 : SecondCountableTopology (sp57) :=
  propLogic52 _ _ _ Shared02.fact45 Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact267 : ¬(BaireSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1179 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : T0Space (sp57) :=
  propLogic52 _ _ _ Shared03.fact695 Shared03.fact1200 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact269 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(T1Space (sp34)) :=
  propLogic44 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic44 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(T2Space (sp34)) :=
  propLogic44 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : TopologyByExample.DSpace (sp78) :=
  propLogic33 _ _ _ Shared03.fact140 Shared02.fact1383 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact274 : TopologyByExample.DSpace (sp34) :=
  propLogic55 _ _ _ fact273 Shared03.fact208 («conditional_rule.sum-d-space» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic44 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact380 («conditional_rule.sum-scott» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact319 («conditional_rule.sum-b-space» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact280 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic44 _ _ _ Shared02.fact323 («conditional_rule.sum-c-space» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition281 : Nonempty TopologyByExample.Telophase := by
  have h612 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h612
private theorem fact282 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  have _h613 : Nonempty TopologyByExample.Telophase := condition281
  have _h614 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact678 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact283 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic41 _ _ _ fact282 («conditional_rule.sum-core-compact» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact284 : ¬(CompactSpace (sp78)) :=
  have _h619 : Nonempty TopologyByExample.Telophase := condition281
  have _h620 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact688 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact285 : ¬(CompactSpace (sp34)) :=
  propLogic41 _ _ _ fact284 («conditional_rule.sum-compact» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact286 : ¬(LocallyCompactSpace (sp78)) :=
  have _h625 : Nonempty TopologyByExample.Telophase := condition281
  have _h626 : Nonempty ℚ := condition190
  propLogic91 _ _ _ Shared03.fact659 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact287 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic41 _ _ _ fact286 («conditional_rule.sum-locally-compact» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact288 : ¬(PrespectralSpace (sp78)) :=
  have _h631 : Nonempty TopologyByExample.Telophase := condition281
  have _h632 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared02.fact436 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact289 : ¬(PrespectralSpace (sp34)) :=
  propLogic41 _ _ _ fact288 («conditional_rule.sum-compact-open-basis» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp78)) :=
  have _h637 : Nonempty TopologyByExample.Telophase := condition281
  have _h638 : Nonempty ℚ := condition190
  propLogic98 _ _ _ _ _ Shared03.fact115 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact291 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic41 _ _ _ fact290 («conditional_rule.sum-coherent» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  have _h643 : Nonempty TopologyByExample.Telophase := condition281
  have _h644 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact689 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic41 _ _ _ fact292 («conditional_rule.sum-noetherian» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic44 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact295 : ¬(Finite (sp34)) :=
  propLogic44 _ _ _ Shared02.fact361 («conditional_rule.sum-finite» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact296 : ¬(Countable (sp78)) :=
  have _h653 : Nonempty TopologyByExample.Telophase := condition281
  have _h654 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared03.fact136 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact297 : ¬(Countable (sp34)) :=
  propLogic41 _ _ _ fact296 («conditional_rule.sum-countable» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact298 : FirstCountableTopology (sp78) :=
  propLogic33 _ _ _ Shared03.fact1190 Shared03.fact686 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact299 : FirstCountableTopology (sp34) :=
  propLogic55 _ _ _ fact298 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact300 : SecondCountableTopology (sp78) :=
  propLogic33 _ _ _ Shared03.fact1189 Shared02.fact45 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact301 : SecondCountableTopology (sp34) :=
  propLogic55 _ _ _ fact300 Shared03.fact227 («conditional_rule.sum-second-countable» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact302 : ¬(BaireSpace (sp34)) :=
  propLogic44 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact303 : T0Space (sp78) :=
  propLogic33 _ _ _ Shared03.fact169 Shared03.fact695 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact304 : T0Space (sp34) :=
  propLogic55 _ _ _ fact303 Shared03.fact243 («conditional_rule.sum-t0» (X := (sp78)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact305 : TopologyByExample.TDSpace (sp30) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared00.fact885 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact306 : ¬(T1Space (sp30)) :=
  propLogic44 _ _ _ Shared00.fact888 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact875 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact308 : ¬(T2Space (sp30)) :=
  propLogic44 _ _ _ Shared00.fact889 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact309 : TopologyByExample.DSpace (sp30) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared00.fact869 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact310 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact891 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact311 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact883 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact312 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic44 _ _ _ Shared00.fact857 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact313 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact879 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact314 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact859 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact315 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact863 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact316 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact317 : ¬(CompactSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact318 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact319 : ¬(PrespectralSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact320 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact865 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact877 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact892 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact323 : ¬(Finite (sp30)) :=
  propLogic44 _ _ _ Shared00.fact871 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact324 : ¬(Countable (sp30)) :=
  propLogic44 _ _ _ Shared00.fact867 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact325 : FirstCountableTopology (sp30) :=
  propLogic55 _ _ _ Shared03.fact686 Shared00.fact873 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact326 : SecondCountableTopology (sp30) :=
  propLogic55 _ _ _ Shared02.fact45 Shared00.fact881 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact327 : ¬(BaireSpace (sp30)) :=
  propLogic44 _ _ _ Shared00.fact861 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact328 : T0Space (sp30) :=
  propLogic55 _ _ _ Shared03.fact695 Shared00.fact887 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact329 : TopologyByExample.TDSpace (sp59) :=
  propLogic52 _ _ _ Shared02.fact1390 Shared00.fact884 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact330 : T1Space (sp59) :=
  propLogic52 _ _ _ Shared03.fact675 Shared00.fact1051 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact331 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact1049 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact332 : ¬(T2Space (sp59)) :=
  propLogic51 _ _ _ Shared00.fact1052 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact333 : TopologyByExample.DSpace (sp59) :=
  propLogic52 _ _ _ Shared02.fact1383 Shared00.fact868 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact334 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact890 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact882 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic51 _ _ _ Shared00.fact856 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact878 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact858 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact862 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : ¬(CompactSpace (sp59)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact342 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact343 : ¬(PrespectralSpace (sp59)) :=
  propLogic49 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact344 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact864 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact345 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact876 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact346 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact1053 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact347 : ¬(Finite (sp59)) :=
  propLogic51 _ _ _ Shared00.fact870 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact348 : ¬(Countable (sp59)) :=
  propLogic51 _ _ _ Shared00.fact866 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact349 : FirstCountableTopology (sp59) :=
  propLogic52 _ _ _ Shared03.fact686 Shared00.fact872 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact350 : SecondCountableTopology (sp59) :=
  propLogic52 _ _ _ Shared02.fact45 Shared00.fact880 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact351 : ¬(BaireSpace (sp59)) :=
  propLogic51 _ _ _ Shared00.fact860 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact352 : T0Space (sp59) :=
  propLogic52 _ _ _ Shared03.fact695 Shared00.fact886 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact353 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1365 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact354 : ¬(T1Space (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1367 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact355 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1357 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact356 : ¬(T2Space (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1368 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact357 : TopologyByExample.DSpace (sp53) :=
  propLogic52 _ _ _ Shared02.fact1383 Shared02.fact1354 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact358 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic52 _ _ _ Shared02.fact1398 Shared02.fact1370 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact359 : TopologyByExample.SoberSpace (sp53) :=
  propLogic52 _ _ _ Shared03.fact677 Shared02.fact1364 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact360 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1341 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact361 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1361 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact362 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1343 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact363 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1348 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact364 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact365 : ¬(CompactSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact366 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact367 : ¬(PrespectralSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1351 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact368 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1349 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1359 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1371 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : ¬(Finite (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1355 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact372 : ¬(Countable (sp53)) :=
  propLogic51 _ _ _ Shared02.fact1353 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : FirstCountableTopology (sp53) :=
  propLogic52 _ _ _ Shared03.fact686 Shared02.fact1356 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact374 : SecondCountableTopology (sp53) :=
  propLogic52 _ _ _ Shared02.fact45 Shared02.fact1362 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact375 : ¬(BaireSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : T0Space (sp53) :=
  propLogic52 _ _ _ Shared03.fact695 Shared02.fact1366 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact377 : TopologyByExample.TDSpace (sp78) :=
  propLogic33 _ _ _ Shared03.fact165 Shared02.fact1390 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact378 : T1Space (sp78) :=
  propLogic33 _ _ _ Shared03.fact139 Shared03.fact675 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact379 : ¬(TopologyByExample.KCSpace (sp78)) :=
  have _h820 : Nonempty TopologyByExample.Telophase := condition281
  have _h821 : Nonempty ℚ := condition190
  propLogic89 _ _ _ Shared02.fact2018 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact380 : ¬(T2Space (sp78)) :=
  have _h824 : Nonempty TopologyByExample.Telophase := condition281
  have _h825 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared02.fact2019 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact381 : TopologyByExample.WellFilteredSpace (sp78) :=
  propLogic33 _ _ _ Shared02.fact1369 Shared02.fact1398 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact382 : TopologyByExample.SoberSpace (sp78) :=
  propLogic33 _ _ _ Shared02.fact1363 Shared03.fact677 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact383 : ¬(AlexandrovDiscrete (sp78)) :=
  have _h832 : Nonempty TopologyByExample.Telophase := condition281
  have _h833 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1261 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact384 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  have _h836 : Nonempty TopologyByExample.Telophase := condition281
  have _h837 : Nonempty ℚ := condition190
  propLogic86 _ _ _ _ _ Shared01.fact1274 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact385 : ¬(TopologyByExample.BSpace (sp78)) :=
  have _h840 : Nonempty TopologyByExample.Telophase := condition281
  have _h841 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1263 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact386 : ¬(TopologyByExample.CSpace (sp78)) :=
  have _h844 : Nonempty TopologyByExample.Telophase := condition281
  have _h845 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1262 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp78)) :=
  have _h848 : Nonempty TopologyByExample.Telophase := condition281
  have _h849 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared02.fact2020 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact388 : ¬(Finite (sp78)) :=
  have _h852 : Nonempty TopologyByExample.Telophase := condition281
  have _h853 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact684 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact389 : ¬(BaireSpace (sp78)) :=
  have _h856 : Nonempty TopologyByExample.Telophase := condition281
  have _h857 : Nonempty ℚ := condition190
  propLogic92 _ _ _ _ _ _ _ Shared03.fact670 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact390 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic18 _ _ fact209 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition391 : Nonempty (sp46) := by
  have h863 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h863
  have h862 : Nonempty (sp46) := inferInstance
  exact h862
private theorem fact392 : ¬(T1Space (sp18)) :=
  have _h864 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h867 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact394 : ¬(T2Space (sp18)) :=
  have _h870 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact395 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic18 _ _ fact213 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic18 _ _ fact214 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact397 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic18 _ _ fact215 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact398 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic18 _ _ fact218 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact399 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic18 _ _ fact220 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact400 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic18 _ _ fact222 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact401 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic18 _ _ fact224 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact402 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic18 _ _ fact225 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact403 : CompactSpace (sp18) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact404 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic18 _ _ fact228 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact405 : ¬(PrespectralSpace (sp18)) :=
  propLogic18 _ _ fact230 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact406 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic18 _ _ fact231 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic18 _ _ fact233 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h899 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact409 : ¬(Finite (sp18)) :=
  propLogic18 _ _ fact237 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact410 : ¬(Countable (sp18)) :=
  propLogic18 _ _ fact239 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact411 : FirstCountableTopology (sp18) :=
  propLogic16 _ _ fact240 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact412 : SecondCountableTopology (sp18) :=
  propLogic16 _ _ fact242 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact413 : ¬(BaireSpace (sp18)) :=
  propLogic18 _ _ fact243 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact414 : T0Space (sp18) :=
  propLogic16 _ _ fact244 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact415 : TopologyByExample.TDSpace (sp29) :=
  propLogic16 _ _ fact245 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition416 : Nonempty (sp57) := by
  have h917 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h917
  have h916 : Nonempty (sp57) := inferInstance
  exact h916
private theorem fact417 : ¬(T1Space (sp29)) :=
  have _h918 : Nonempty (sp57) := condition416
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact418 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h921 : Nonempty (sp57) := condition416
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact419 : ¬(T2Space (sp29)) :=
  have _h924 : Nonempty (sp57) := condition416
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact420 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic18 _ _ fact249 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact421 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic18 _ _ fact250 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact422 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic18 _ _ fact251 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact423 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic18 _ _ fact252 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact424 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic18 _ _ fact253 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact425 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic18 _ _ fact254 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact426 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic18 _ _ fact255 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact427 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic18 _ _ fact256 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact428 : CompactSpace (sp29) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact429 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic18 _ _ fact258 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact430 : ¬(PrespectralSpace (sp29)) :=
  propLogic18 _ _ fact259 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact431 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic18 _ _ fact260 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact432 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic18 _ _ fact261 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact433 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h953 : Nonempty (sp57) := condition416
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact434 : ¬(Finite (sp29)) :=
  propLogic18 _ _ fact263 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact435 : ¬(Countable (sp29)) :=
  propLogic18 _ _ fact264 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact436 : FirstCountableTopology (sp29) :=
  propLogic16 _ _ fact265 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact437 : SecondCountableTopology (sp29) :=
  propLogic16 _ _ fact266 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact438 : ¬(BaireSpace (sp29)) :=
  propLogic18 _ _ fact267 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact439 : T0Space (sp29) :=
  propLogic16 _ _ fact268 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact440 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic18 _ _ fact269 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition441 : Nonempty (sp78) := by
  have h972 : Nonempty TopologyByExample.Telophase := condition281
  let : Nonempty TopologyByExample.Telophase := h972
  have h973 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h973
  have h971 : Nonempty (sp78) := inferInstance
  exact h971
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition442 : Nonempty (sp34) := by
  have h974 : Nonempty (sp78) := condition441
  let : Nonempty (sp78) := h974
  have h970 : Nonempty (sp34) := inferInstance
  exact h970
private theorem fact443 : ¬(T1Space (sp10)) :=
  have _h975 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact444 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h978 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact445 : ¬(T2Space (sp10)) :=
  have _h981 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact446 : TopologyByExample.DSpace (sp10) :=
  propLogic16 _ _ fact274 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact447 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic18 _ _ fact275 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact448 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic18 _ _ fact276 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact449 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic18 _ _ fact277 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact450 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic18 _ _ fact278 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact451 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic18 _ _ fact279 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact452 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic18 _ _ fact280 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact453 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic18 _ _ fact283 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact454 : CompactSpace (sp10) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact455 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic18 _ _ fact287 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact456 : ¬(PrespectralSpace (sp10)) :=
  propLogic18 _ _ fact289 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact457 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic18 _ _ fact291 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic18 _ _ fact293 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact459 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1010 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact460 : ¬(Finite (sp10)) :=
  propLogic18 _ _ fact295 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact461 : ¬(Countable (sp10)) :=
  propLogic18 _ _ fact297 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact462 : FirstCountableTopology (sp10) :=
  propLogic16 _ _ fact299 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact463 : SecondCountableTopology (sp10) :=
  propLogic16 _ _ fact301 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact464 : ¬(BaireSpace (sp10)) :=
  propLogic18 _ _ fact302 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact465 : T0Space (sp10) :=
  propLogic16 _ _ fact304 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact466 : TopologyByExample.TDSpace (sp62) :=
  propLogic16 _ _ fact377 («conditional_rule.open-extension-t-d» (X := (sp78)))
private theorem fact467 : TopologyByExample.TDSpace (sp38) :=
  propLogic87 _ _ _ Shared03.fact1044 fact466 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact468 : ¬(T1Space (sp62)) :=
  have _h1030 : Nonempty (sp78) := condition441
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp78)))
private theorem fact469 : ¬(T1Space (sp38)) :=
  propLogic53 _ _ _ fact468 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact470 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact471 : ¬(T2Space (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact472 : TopologyByExample.DSpace (sp62) :=
  propLogic16 _ _ fact273 («conditional_rule.open-extension-d-space» (X := (sp78)))
private theorem fact473 : TopologyByExample.DSpace (sp38) :=
  propLogic87 _ _ _ Shared03.fact206 fact472 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact474 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic50 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact475 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact476 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact477 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact478 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact479 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact480 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic18 _ _ fact282 («conditional_rule.open-extension-core-compact» (X := (sp78)))
private theorem fact481 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic53 _ _ _ fact480 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact482 : CompactSpace (sp62) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp78)))
private theorem fact483 : CompactSpace (sp38) :=
  propLogic87 _ _ _ Shared03.fact1025 fact482 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact484 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic18 _ _ fact286 («conditional_rule.open-extension-locally-compact» (X := (sp78)))
private theorem fact485 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic53 _ _ _ fact484 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact486 : ¬(PrespectralSpace (sp62)) :=
  propLogic18 _ _ fact288 («conditional_rule.open-extension-compact-open-basis» (X := (sp78)))
private theorem fact487 : ¬(PrespectralSpace (sp38)) :=
  propLogic53 _ _ _ fact486 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact488 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic18 _ _ fact290 («conditional_rule.open-extension-coherent» (X := (sp78)))
private theorem fact489 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic53 _ _ _ fact488 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact490 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic18 _ _ fact292 («conditional_rule.open-extension-noetherian» (X := (sp78)))
private theorem fact491 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic53 _ _ _ fact490 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact492 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact493 : ¬(Finite (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact494 : ¬(Countable (sp62)) :=
  propLogic18 _ _ fact296 («conditional_rule.open-extension-countable» (X := (sp78)))
private theorem fact495 : ¬(Countable (sp38)) :=
  propLogic53 _ _ _ fact494 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact496 : FirstCountableTopology (sp62) :=
  propLogic16 _ _ fact298 («conditional_rule.open-extension-first-countable» (X := (sp78)))
private theorem fact497 : FirstCountableTopology (sp38) :=
  propLogic87 _ _ _ Shared03.fact214 fact496 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact498 : SecondCountableTopology (sp62) :=
  propLogic16 _ _ fact300 («conditional_rule.open-extension-second-countable» (X := (sp78)))
private theorem fact499 : SecondCountableTopology (sp38) :=
  propLogic87 _ _ _ Shared03.fact213 fact498 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact500 : ¬(BaireSpace (sp38)) :=
  propLogic50 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact501 : T0Space (sp62) :=
  propLogic16 _ _ fact303 («conditional_rule.open-extension-t0» (X := (sp78)))
private theorem fact502 : T0Space (sp38) :=
  propLogic87 _ _ _ Shared03.fact241 fact501 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp62)))
private theorem fact503 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic18 _ _ fact353 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition504 : Nonempty (sp53) := by
  have h1103 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h1103
  have h1102 : Nonempty (sp53) := inferInstance
  exact h1102
private theorem fact505 : ¬(T1Space (sp27)) :=
  have _h1104 : Nonempty (sp53) := condition504
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact506 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1107 : Nonempty (sp53) := condition504
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact507 : ¬(T2Space (sp27)) :=
  have _h1110 : Nonempty (sp53) := condition504
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact508 : TopologyByExample.DSpace (sp27) :=
  propLogic16 _ _ fact357 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact509 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic16 _ _ fact358 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact510 : TopologyByExample.SoberSpace (sp27) :=
  propLogic16 _ _ fact359 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact511 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic18 _ _ fact360 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact512 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic18 _ _ fact361 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact513 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic18 _ _ fact362 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact514 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic18 _ _ fact363 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact515 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic18 _ _ fact364 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact516 : CompactSpace (sp27) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact517 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic18 _ _ fact366 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact518 : ¬(PrespectralSpace (sp27)) :=
  propLogic18 _ _ fact367 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact519 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic18 _ _ fact368 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact520 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic18 _ _ fact369 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact521 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1139 : Nonempty (sp53) := condition504
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact522 : ¬(Finite (sp27)) :=
  propLogic18 _ _ fact371 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact523 : ¬(Countable (sp27)) :=
  propLogic18 _ _ fact372 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact524 : FirstCountableTopology (sp27) :=
  propLogic16 _ _ fact373 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact525 : SecondCountableTopology (sp27) :=
  propLogic16 _ _ fact374 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact526 : ¬(BaireSpace (sp27)) :=
  propLogic18 _ _ fact375 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact527 : T0Space (sp27) :=
  propLogic16 _ _ fact376 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact528 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1154 : Nonempty (sp78) := condition441
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp78)))
private theorem fact529 : ¬(T2Space (sp62)) :=
  have _h1157 : Nonempty (sp78) := condition441
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp78)))
private theorem fact530 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic16 _ _ fact381 («conditional_rule.open-extension-well-filtered» (X := (sp78)))
private theorem fact531 : TopologyByExample.SoberSpace (sp62) :=
  propLogic16 _ _ fact382 («conditional_rule.open-extension-sober» (X := (sp78)))
private theorem fact532 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic18 _ _ fact383 («conditional_rule.open-extension-alexandrov» (X := (sp78)))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic18 _ _ fact384 («conditional_rule.open-extension-scott» (X := (sp78)))
private theorem fact534 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic18 _ _ fact385 («conditional_rule.open-extension-b-space» (X := (sp78)))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic18 _ _ fact386 («conditional_rule.open-extension-c-space» (X := (sp78)))
private theorem fact536 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1172 : Nonempty (sp78) := condition441
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp78)))
private theorem fact537 : ¬(Finite (sp62)) :=
  propLogic18 _ _ fact388 («conditional_rule.open-extension-finite» (X := (sp78)))
private theorem fact538 : ¬(BaireSpace (sp62)) :=
  propLogic18 _ _ fact389 («conditional_rule.open-extension-baire» (X := (sp78)))
private theorem fact539 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1761 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact540 : ¬(T1Space (sp61)) :=
  propLogic44 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact541 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact542 : ¬(T2Space (sp61)) :=
  propLogic44 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact543 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact811 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1474 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1469 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact546 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1729 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact547 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic55 _ _ _ Shared03.fact818 Shared03.fact822 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact548 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1732 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact549 : TopologyByExample.CSpace (sp61) :=
  propLogic55 _ _ _ Shared03.fact801 Shared03.fact820 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact550 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic55 _ _ _ Shared03.fact803 Shared03.fact273 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact551 : ¬(CompactSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1738 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact552 : LocallyCompactSpace (sp61) :=
  propLogic55 _ _ _ Shared03.fact802 Shared03.fact272 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact553 : ¬(PrespectralSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1731 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact554 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact555 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact556 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact1173 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact557 : ¬(Finite (sp61)) :=
  propLogic44 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact558 : ¬(Countable (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1728 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact559 : FirstCountableTopology (sp61) :=
  propLogic55 _ _ _ Shared03.fact1461 Shared03.fact1620 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact560 : SecondCountableTopology (sp61) :=
  propLogic55 _ _ _ Shared03.fact1460 Shared03.fact1629 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact561 : ¬(BaireSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact1468 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact562 : T0Space (sp61) :=
  propLogic55 _ _ _ Shared03.fact831 Shared03.fact310 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact563 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic18 _ _ Shared02.fact1335 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition564 : Nonempty (sp51) := by
  have h1230 : Nonempty TopologyByExample.RealScottSpace := condition121
  let : Nonempty TopologyByExample.RealScottSpace := h1230
  have h1231 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition216
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1231
  have h1229 : Nonempty (sp51) := inferInstance
  exact h1229
private theorem fact565 : ¬(T1Space (sp24)) :=
  have _h1232 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact566 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1235 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact567 : ¬(T2Space (sp24)) :=
  have _h1238 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact568 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic18 _ _ Shared02.fact1329 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact569 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic18 _ _ Shared02.fact1340 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact570 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic18 _ _ Shared02.fact1333 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact571 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic18 _ _ fact217 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact572 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic18 _ _ fact219 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic18 _ _ fact221 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact574 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic18 _ _ fact223 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact575 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic16 _ _ Shared02.fact1323 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact576 : CompactSpace (sp24) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact577 : LocallyCompactSpace (sp24) :=
  propLogic16 _ _ Shared02.fact1332 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact578 : ¬(PrespectralSpace (sp24)) :=
  propLogic18 _ _ fact229 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact579 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic18 _ _ Shared02.fact1319 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact580 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic18 _ _ fact232 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact581 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1267 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact582 : ¬(Finite (sp24)) :=
  propLogic18 _ _ fact236 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact583 : ¬(Countable (sp24)) :=
  propLogic18 _ _ fact238 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact584 : FirstCountableTopology (sp24) :=
  propLogic16 _ _ Shared02.fact1330 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact585 : SecondCountableTopology (sp24) :=
  propLogic16 _ _ fact241 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact586 : ¬(BaireSpace (sp24)) :=
  propLogic18 _ _ Shared02.fact1318 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact587 : T0Space (sp24) :=
  propLogic16 _ _ Shared02.fact1336 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact588 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic18 _ _ fact539 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition589 : Nonempty (sp61) := by
  have h1285 : Nonempty TopologyByExample.RealScottSpace := condition121
  let : Nonempty TopologyByExample.RealScottSpace := h1285
  have h1284 : Nonempty (sp61) := inferInstance
  exact h1284
private theorem fact590 : ¬(T1Space (sp32)) :=
  have _h1286 : Nonempty (sp61) := condition589
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact591 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1289 : Nonempty (sp61) := condition589
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact592 : ¬(T2Space (sp32)) :=
  have _h1292 : Nonempty (sp61) := condition589
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact593 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic18 _ _ fact543 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact594 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic18 _ _ fact544 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact595 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic18 _ _ fact545 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact596 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic18 _ _ fact546 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact597 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic16 _ _ fact547 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact598 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic18 _ _ fact548 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact599 : TopologyByExample.CSpace (sp32) :=
  propLogic16 _ _ fact549 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact600 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic16 _ _ fact550 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact601 : CompactSpace (sp32) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact602 : LocallyCompactSpace (sp32) :=
  propLogic16 _ _ fact552 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact603 : ¬(PrespectralSpace (sp32)) :=
  propLogic18 _ _ fact553 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact604 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic18 _ _ fact554 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact605 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic18 _ _ fact555 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact606 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1321 : Nonempty (sp61) := condition589
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact607 : ¬(Finite (sp32)) :=
  propLogic18 _ _ fact557 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact608 : ¬(Countable (sp32)) :=
  propLogic18 _ _ fact558 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact609 : FirstCountableTopology (sp32) :=
  propLogic16 _ _ fact559 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact610 : SecondCountableTopology (sp32) :=
  propLogic16 _ _ fact560 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact611 : ¬(BaireSpace (sp32)) :=
  propLogic18 _ _ fact561 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact612 : T0Space (sp32) :=
  propLogic16 _ _ fact562 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact613 : ¬(TopologyByExample.TDSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact1761 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact614 : ¬(T1Space (sp73)) :=
  propLogic44 _ _ _ Shared02.fact1337 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact615 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic44 _ _ _ Shared01.fact1292 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact616 : ¬(T2Space (sp73)) :=
  propLogic44 _ _ _ Shared01.fact1297 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact617 : ¬(TopologyByExample.DSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact811 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact618 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact1474 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact619 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact1469 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact620 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic41 _ _ _ Shared01.fact1261 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact621 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic41 _ _ _ Shared01.fact1274 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact622 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic41 _ _ _ Shared01.fact1263 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact623 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic41 _ _ _ Shared01.fact1262 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact624 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact625 : ¬(CompactSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact626 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact627 : ¬(PrespectralSpace (sp73)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact628 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared03.fact1454 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact629 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact630 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic44 _ _ _ Shared01.fact1298 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact631 : ¬(Finite (sp73)) :=
  propLogic41 _ _ _ Shared03.fact684 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact632 : ¬(Countable (sp73)) :=
  propLogic44 _ _ _ Shared03.fact1728 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact633 : FirstCountableTopology (sp73) :=
  propLogic55 _ _ _ Shared03.fact686 Shared03.fact1461 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact634 : SecondCountableTopology (sp73) :=
  propLogic55 _ _ _ Shared02.fact45 Shared03.fact1460 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact635 : ¬(BaireSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact636 : T0Space (sp73) :=
  propLogic55 _ _ _ Shared03.fact695 Shared03.fact831 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact637 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic18 _ _ fact613 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition638 : Nonempty (sp73) := by
  have h1387 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h1387
  have h1386 : Nonempty (sp73) := inferInstance
  exact h1386
private theorem fact639 : ¬(T1Space (sp56)) :=
  have _h1388 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact640 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1391 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact641 : ¬(T2Space (sp56)) :=
  have _h1394 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact642 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic18 _ _ fact617 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact643 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic18 _ _ fact618 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact644 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic18 _ _ fact619 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact645 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic18 _ _ fact620 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact646 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic18 _ _ fact621 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact647 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic18 _ _ fact622 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact648 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic18 _ _ fact623 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact649 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic18 _ _ fact624 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact650 : CompactSpace (sp56) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact651 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic18 _ _ fact626 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact652 : ¬(PrespectralSpace (sp56)) :=
  propLogic18 _ _ fact627 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact653 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic16 _ _ fact628 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact654 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic18 _ _ fact629 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact655 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1423 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact656 : ¬(Finite (sp56)) :=
  propLogic18 _ _ fact631 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact657 : ¬(Countable (sp56)) :=
  propLogic18 _ _ fact632 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact658 : FirstCountableTopology (sp56) :=
  propLogic16 _ _ fact633 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact659 : SecondCountableTopology (sp56) :=
  propLogic16 _ _ fact634 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact660 : ¬(BaireSpace (sp56)) :=
  propLogic18 _ _ fact635 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact661 : T0Space (sp56) :=
  propLogic16 _ _ fact636 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact662 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic10 _ _ Shared03.fact1761 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact663 : ¬(T1Space (sp65)) :=
  have _h1440 : Nonempty TopologyByExample.RealScottSpace := condition121
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact664 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1443 : Nonempty TopologyByExample.RealScottSpace := condition121
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact665 : ¬(T2Space (sp65)) :=
  have _h1446 : Nonempty TopologyByExample.RealScottSpace := condition121
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact666 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic10 _ _ Shared03.fact811 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact667 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic10 _ _ Shared03.fact1474 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact668 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic10 _ _ Shared03.fact1469 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact669 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic10 _ _ Shared03.fact1729 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact670 : TopologyByExample.ScottTopologySpace (sp65) :=
  propLogic2 _ _ Shared03.fact818 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact671 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic10 _ _ Shared03.fact1732 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact672 : TopologyByExample.CSpace (sp65) :=
  propLogic2 _ _ Shared03.fact801 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact673 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic2 _ _ Shared03.fact803 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact674 : CompactSpace (sp65) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact675 : LocallyCompactSpace (sp65) :=
  propLogic2 _ _ Shared03.fact802 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact676 : ¬(PrespectralSpace (sp65)) :=
  propLogic10 _ _ Shared03.fact1731 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact677 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic2 _ _ Shared03.fact1454 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact678 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic10 _ _ Shared01.fact1294 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact679 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1475 : Nonempty TopologyByExample.RealScottSpace := condition121
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact680 : ¬(Finite (sp65)) :=
  propLogic10 _ _ Shared01.fact1291 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact681 : ¬(Countable (sp65)) :=
  propLogic10 _ _ Shared03.fact1728 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact682 : FirstCountableTopology (sp65) :=
  propLogic2 _ _ Shared03.fact1461 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact683 : SecondCountableTopology (sp65) :=
  propLogic2 _ _ Shared03.fact1460 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact684 : ¬(BaireSpace (sp65)) :=
  propLogic10 _ _ Shared03.fact1468 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact685 : T0Space (sp65) :=
  propLogic2 _ _ Shared03.fact831 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact686 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic126 _ _ Shared03.fact675 («conditional_rule.countable-power-t-d» (X := (ℚ)))
private theorem fact687 : T1Space (ℕ → ℚ) :=
  propLogic2 _ _ Shared03.fact675 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact688 : TopologyByExample.KCSquare ℚ :=
  propLogic9 _ _ Shared03.fact669 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℚ)))
private theorem fact689 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic126 _ _ fact688 («conditional_rule.countable-power-kc-space» (X := (ℚ)))
private theorem fact690 : T2Space (ℕ → ℚ) :=
  propLogic2 _ _ Shared03.fact669 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact691 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic2 _ _ Shared02.fact1383 («conditional_rule.countable-power-d-space» (X := (ℚ)))
private theorem fact692 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic2 _ _ Shared02.fact1398 («conditional_rule.countable-power-well-filtered» (X := (ℚ)))
private theorem fact693 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic2 _ _ Shared03.fact677 («conditional_rule.countable-power-sober» (X := (ℚ)))
private theorem fact694 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact695 : ¬(Subsingleton ℚ) :=
  have _h1510 : Nonempty ℚ := condition190
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact696 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic4 _ _ _ Shared03.fact666 fact695 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact697 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic20 _ _ _ Shared03.fact669 fact696 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact698 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic81 _ _ _ fact697 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact699 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic1 _ _ fact698 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact700 : ParacompactSpace ℚ :=
  propLogic6 _ _ Shared03.fact668 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
private theorem fact701 : TopologyByExample.MetacompactSpace ℚ :=
  propLogic9 _ _ fact700 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (ℚ)))
private theorem fact702 : ¬(TopologyByExample.UltraconnectedSpace ℚ) :=
  propLogic31 _ _ _ fact701 Shared03.fact688 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (ℚ)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic171 _ _ _ _ _ fact702 («conditional_rule.countable-power-scott» (X := (ℚ)))
private theorem fact704 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic172 _ _ _ _ Shared03.fact688 («conditional_rule.countable-power-b-space» (X := (ℚ)))
private theorem fact705 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic172 _ _ _ _ Shared03.fact688 («conditional_rule.countable-power-c-space» (X := (ℚ)))
private theorem fact706 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic173 _ _ _ Shared03.fact688 («conditional_rule.countable-power-core-compact» (X := (ℚ)))
private theorem fact707 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic10 _ _ Shared03.fact688 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact708 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic173 _ _ _ Shared03.fact688 («conditional_rule.countable-power-locally-compact» (X := (ℚ)))
private theorem fact709 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic173 _ _ _ Shared03.fact688 («conditional_rule.countable-power-compact-open-basis» (X := (ℚ)))
private theorem fact710 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic9 _ _ fact689 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact711 : ¬(IndiscreteTopology ℚ) :=
  propLogic3 _ _ Shared03.fact688 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℚ)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic174 _ _ _ _ fact711 («conditional_rule.countable-power-indiscrete» (X := (ℚ)))
private theorem fact713 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic2 _ _ Shared01.fact1278 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact714 : ¬(Finite (ℕ → ℚ)) :=
  propLogic3 _ _ fact707 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact715 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic68 _ _ Shared03.fact688 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact716 : ¬(Countable (ℕ → ℚ)) :=
  propLogic1 _ _ fact715 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact717 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic2 _ _ Shared03.fact686 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact718 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic2 _ _ Shared02.fact45 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact719 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic57 _ _ _ _ Shared03.fact666 Shared03.fact675 fact694 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact720 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic12 _ _ fact719 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition721 : Nonempty (ℕ → ℚ) := by
  have h1559 : Nonempty (ℕ → ℚ) := inferInstance
  exact h1559
private theorem fact722 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h1560 : Nonempty (ℕ → ℚ) := condition721
  propLogic1 _ _ fact720 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact723 : T0Space (ℕ → ℚ) :=
  propLogic2 _ _ Shared03.fact695 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact724 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1634 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact725 : ¬(T1Space (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1637 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1623 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact727 : ¬(T2Space (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1638 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact728 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1619 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1639 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1632 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact731 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1261 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1274 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1263 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1262 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact735 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact736 : ¬(CompactSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact737 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact738 : ¬(PrespectralSpace (sp19)) :=
  propLogic49 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact739 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1608 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic51 _ _ _ Shared03.fact1640 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact742 : ¬(Finite (sp19)) :=
  propLogic49 _ _ _ Shared03.fact684 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact743 : Countable (sp19) :=
  propLogic52 _ _ _ Shared03.fact666 Shared03.fact1618 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact744 : FirstCountableTopology (sp19) :=
  propLogic52 _ _ _ Shared03.fact686 Shared03.fact1622 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact745 : SecondCountableTopology (sp19) :=
  propLogic52 _ _ _ Shared02.fact45 Shared03.fact1631 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact746 : ¬(BaireSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact747 : T0Space (sp19) :=
  propLogic52 _ _ _ Shared03.fact695 Shared03.fact1636 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact748 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(T1Space (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic44 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : ¬(T2Space (sp31)) :=
  propLogic44 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : TopologyByExample.DSpace (sp74) :=
  propLogic33 _ _ _ Shared03.fact821 Shared02.fact1383 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact753 : TopologyByExample.DSpace (sp31) :=
  propLogic55 _ _ _ fact752 Shared03.fact208 («conditional_rule.sum-d-space» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic44 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic44 _ _ _ Shared02.fact380 («conditional_rule.sum-scott» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic44 _ _ _ Shared02.fact319 («conditional_rule.sum-b-space» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic44 _ _ _ Shared02.fact323 («conditional_rule.sum-c-space» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition760 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1638 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1638
private theorem fact761 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  have _h1639 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1640 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact678 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact762 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic41 _ _ _ fact761 («conditional_rule.sum-core-compact» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(CompactSpace (sp74)) :=
  have _h1645 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1646 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact688 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact764 : ¬(CompactSpace (sp31)) :=
  propLogic41 _ _ _ fact763 («conditional_rule.sum-compact» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(LocallyCompactSpace (sp74)) :=
  have _h1651 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1652 : Nonempty ℚ := condition190
  propLogic91 _ _ _ Shared03.fact659 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact766 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic41 _ _ _ fact765 («conditional_rule.sum-locally-compact» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(PrespectralSpace (sp74)) :=
  have _h1657 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1658 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared02.fact436 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact768 : ¬(PrespectralSpace (sp31)) :=
  propLogic41 _ _ _ fact767 («conditional_rule.sum-compact-open-basis» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(TopologyByExample.CoherentSpace (sp74)) :=
  have _h1663 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1664 : Nonempty ℚ := condition190
  propLogic98 _ _ _ _ _ Shared03.fact262 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact770 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic41 _ _ _ fact769 («conditional_rule.sum-coherent» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  have _h1669 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1670 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared03.fact297 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact772 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic41 _ _ _ fact771 («conditional_rule.sum-noetherian» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic44 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(Finite (sp31)) :=
  propLogic44 _ _ _ Shared02.fact361 («conditional_rule.sum-finite» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : Countable (sp74) :=
  propLogic33 _ _ _ Shared03.fact277 Shared03.fact666 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact776 : Countable (sp31) :=
  propLogic55 _ _ _ fact775 Shared01.fact1049 («conditional_rule.sum-countable» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : FirstCountableTopology (sp74) :=
  propLogic33 _ _ _ Shared03.fact1620 Shared03.fact686 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact778 : FirstCountableTopology (sp31) :=
  propLogic55 _ _ _ fact777 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : SecondCountableTopology (sp74) :=
  propLogic33 _ _ _ Shared03.fact1629 Shared02.fact45 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact780 : SecondCountableTopology (sp31) :=
  propLogic55 _ _ _ fact779 Shared03.fact227 («conditional_rule.sum-second-countable» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(BaireSpace (sp31)) :=
  propLogic44 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : T0Space (sp74) :=
  propLogic33 _ _ _ Shared03.fact310 Shared03.fact695 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact783 : T0Space (sp31) :=
  propLogic55 _ _ _ fact782 Shared03.fact243 («conditional_rule.sum-t0» (X := (sp74)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : TopologyByExample.TDSpace (sp52) :=
  propLogic52 _ _ _ Shared02.fact1390 Shared03.fact1045 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact785 : ¬(T1Space (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1047 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1037 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact787 : ¬(T2Space (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1049 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact788 : TopologyByExample.DSpace (sp52) :=
  propLogic52 _ _ _ Shared02.fact1383 Shared03.fact1029 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1050 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1043 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact791 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1014 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1041 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1017 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1023 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact796 : ¬(CompactSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact797 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact798 : ¬(PrespectralSpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact799 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1024 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1039 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1053 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact802 : ¬(Finite (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1033 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact803 : Countable (sp52) :=
  propLogic52 _ _ _ Shared03.fact666 Shared03.fact1028 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact804 : FirstCountableTopology (sp52) :=
  propLogic52 _ _ _ Shared03.fact686 Shared03.fact1034 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact805 : SecondCountableTopology (sp52) :=
  propLogic52 _ _ _ Shared02.fact45 Shared03.fact1042 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact806 : ¬(BaireSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact1022 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact807 : T0Space (sp52) :=
  propLogic52 _ _ _ Shared03.fact695 Shared03.fact1046 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact808 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic51 _ _ _ Shared03.fact1633 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : ¬(T1Space (sp49)) :=
  propLogic51 _ _ _ Shared01.fact1160 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic51 _ _ _ Shared01.fact1149 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact811 : ¬(T2Space (sp49)) :=
  propLogic51 _ _ _ Shared01.fact1162 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact812 : TopologyByExample.DSpace (sp49) :=
  propLogic52 _ _ _ Shared02.fact1383 Shared01.fact1145 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact813 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic52 _ _ _ Shared02.fact1398 Shared01.fact1164 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact814 : TopologyByExample.SoberSpace (sp49) :=
  propLogic52 _ _ _ Shared03.fact677 Shared01.fact1157 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact815 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic51 _ _ _ Shared03.fact1600 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic49 _ _ _ Shared01.fact1274 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic49 _ _ _ Shared01.fact1263 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic49 _ _ _ Shared01.fact1262 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact820 : ¬(CompactSpace (sp49)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact821 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact822 : ¬(PrespectralSpace (sp49)) :=
  propLogic49 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact823 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic51 _ _ _ Shared03.fact1607 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic51 _ _ _ Shared03.fact1720 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic51 _ _ _ Shared01.fact1168 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact826 : ¬(Finite (sp49)) :=
  propLogic51 _ _ _ Shared01.fact1146 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact827 : Countable (sp49) :=
  propLogic52 _ _ _ Shared03.fact666 Shared03.fact1617 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact828 : FirstCountableTopology (sp49) :=
  propLogic52 _ _ _ Shared03.fact686 Shared03.fact1621 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact829 : SecondCountableTopology (sp49) :=
  propLogic52 _ _ _ Shared02.fact45 Shared03.fact1630 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact830 : ¬(BaireSpace (sp49)) :=
  propLogic49 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact831 : T0Space (sp49) :=
  propLogic52 _ _ _ Shared03.fact695 Shared03.fact1635 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact832 : TopologyByExample.TDSpace (sp74) :=
  propLogic33 _ _ _ Shared03.fact311 Shared02.fact1390 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact833 : ¬(T1Space (sp74)) :=
  have _h1794 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1795 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared03.fact1165 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact834 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h1798 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1799 : Nonempty ℚ := condition190
  propLogic89 _ _ _ Shared03.fact1155 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact835 : ¬(T2Space (sp74)) :=
  have _h1802 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1803 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared03.fact1167 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact836 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic33 _ _ _ Shared03.fact1169 Shared02.fact1398 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact837 : TopologyByExample.SoberSpace (sp74) :=
  propLogic33 _ _ _ Shared03.fact1158 Shared03.fact677 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact838 : ¬(AlexandrovDiscrete (sp74)) :=
  have _h1810 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1811 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1261 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact839 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  have _h1814 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1815 : Nonempty ℚ := condition190
  propLogic86 _ _ _ _ _ Shared01.fact1274 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact840 : ¬(TopologyByExample.BSpace (sp74)) :=
  have _h1818 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1819 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1263 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact841 : ¬(TopologyByExample.CSpace (sp74)) :=
  have _h1822 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1823 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1262 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact842 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h1826 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1827 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared03.fact1173 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact843 : ¬(Finite (sp74)) :=
  have _h1830 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1831 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared03.fact285 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact844 : ¬(BaireSpace (sp74)) :=
  have _h1834 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1835 : Nonempty ℚ := condition190
  propLogic92 _ _ _ _ _ _ _ Shared03.fact670 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact845 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic18 _ _ fact724 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition846 : Nonempty (sp19) := by
  have h1841 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h1841
  have h1840 : Nonempty (sp19) := inferInstance
  exact h1840
private theorem fact847 : ¬(T1Space (sp4)) :=
  have _h1842 : Nonempty (sp19) := condition846
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact848 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1845 : Nonempty (sp19) := condition846
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact849 : ¬(T2Space (sp4)) :=
  have _h1848 : Nonempty (sp19) := condition846
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact850 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic18 _ _ fact728 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact851 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic18 _ _ fact729 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact852 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic18 _ _ fact730 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact853 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic18 _ _ fact731 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact854 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic18 _ _ fact732 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact855 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic18 _ _ fact733 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact856 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic18 _ _ fact734 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact857 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic18 _ _ fact735 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact858 : CompactSpace (sp4) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact859 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic18 _ _ fact737 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact860 : ¬(PrespectralSpace (sp4)) :=
  propLogic18 _ _ fact738 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact861 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic18 _ _ fact739 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact862 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic18 _ _ fact740 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact863 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1877 : Nonempty (sp19) := condition846
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact864 : ¬(Finite (sp4)) :=
  propLogic18 _ _ fact742 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact865 : Countable (sp4) :=
  propLogic16 _ _ fact743 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact866 : FirstCountableTopology (sp4) :=
  propLogic16 _ _ fact744 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact867 : SecondCountableTopology (sp4) :=
  propLogic16 _ _ fact745 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact868 : ¬(BaireSpace (sp4)) :=
  propLogic18 _ _ fact746 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact869 : T0Space (sp4) :=
  propLogic16 _ _ fact747 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact870 : TopologyByExample.TDSpace (sp58) :=
  propLogic16 _ _ fact832 («conditional_rule.open-extension-t-d» (X := (sp74)))
private theorem fact871 : TopologyByExample.TDSpace (sp25) :=
  propLogic87 _ _ _ Shared03.fact90 fact870 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact872 : ¬(T1Space (sp25)) :=
  propLogic50 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact873 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact874 : ¬(T2Space (sp25)) :=
  propLogic50 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact875 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact876 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact877 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact878 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic18 _ _ fact838 («conditional_rule.open-extension-alexandrov» (X := (sp74)))
private theorem fact879 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic53 _ _ _ fact878 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact880 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic18 _ _ fact839 («conditional_rule.open-extension-scott» (X := (sp74)))
private theorem fact881 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic53 _ _ _ fact880 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact882 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic18 _ _ fact840 («conditional_rule.open-extension-b-space» (X := (sp74)))
private theorem fact883 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic53 _ _ _ fact882 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact884 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic18 _ _ fact841 («conditional_rule.open-extension-c-space» (X := (sp74)))
private theorem fact885 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic53 _ _ _ fact884 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact886 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic18 _ _ fact761 («conditional_rule.open-extension-core-compact» (X := (sp74)))
private theorem fact887 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic53 _ _ _ fact886 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact888 : CompactSpace (sp58) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp74)))
private theorem fact889 : CompactSpace (sp25) :=
  propLogic87 _ _ _ Shared03.fact267 fact888 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact890 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic18 _ _ fact765 («conditional_rule.open-extension-locally-compact» (X := (sp74)))
private theorem fact891 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic53 _ _ _ fact890 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact892 : ¬(PrespectralSpace (sp58)) :=
  propLogic18 _ _ fact767 («conditional_rule.open-extension-compact-open-basis» (X := (sp74)))
private theorem fact893 : ¬(PrespectralSpace (sp25)) :=
  propLogic53 _ _ _ fact892 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact894 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic18 _ _ fact769 («conditional_rule.open-extension-coherent» (X := (sp74)))
private theorem fact895 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic53 _ _ _ fact894 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact896 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic18 _ _ fact771 («conditional_rule.open-extension-noetherian» (X := (sp74)))
private theorem fact897 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic53 _ _ _ fact896 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact898 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact899 : ¬(Finite (sp25)) :=
  propLogic50 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact900 : Countable (sp58) :=
  propLogic16 _ _ fact775 («conditional_rule.open-extension-countable» (X := (sp74)))
private theorem fact901 : Countable (sp25) :=
  propLogic87 _ _ _ Shared03.fact80 fact900 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact902 : FirstCountableTopology (sp58) :=
  propLogic16 _ _ fact777 («conditional_rule.open-extension-first-countable» (X := (sp74)))
private theorem fact903 : FirstCountableTopology (sp25) :=
  propLogic87 _ _ _ Shared03.fact68 fact902 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact904 : SecondCountableTopology (sp58) :=
  propLogic16 _ _ fact779 («conditional_rule.open-extension-second-countable» (X := (sp74)))
private theorem fact905 : SecondCountableTopology (sp25) :=
  propLogic87 _ _ _ Shared03.fact81 fact904 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact906 : ¬(BaireSpace (sp25)) :=
  propLogic50 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact907 : T0Space (sp58) :=
  propLogic16 _ _ fact782 («conditional_rule.open-extension-t0» (X := (sp74)))
private theorem fact908 : T0Space (sp25) :=
  propLogic87 _ _ _ Shared03.fact89 fact907 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact909 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic18 _ _ fact748 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition910 : Nonempty (sp74) := by
  have h1974 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  let : Nonempty TopologyByExample.PosetTwoZeros := h1974
  have h1975 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h1975
  have h1973 : Nonempty (sp74) := inferInstance
  exact h1973
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition911 : Nonempty (sp31) := by
  have h1976 : Nonempty (sp74) := condition910
  let : Nonempty (sp74) := h1976
  have h1972 : Nonempty (sp31) := inferInstance
  exact h1972
private theorem fact912 : ¬(T1Space (sp7)) :=
  have _h1977 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact913 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1980 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact914 : ¬(T2Space (sp7)) :=
  have _h1983 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact915 : TopologyByExample.DSpace (sp7) :=
  propLogic16 _ _ fact753 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact916 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic18 _ _ fact754 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact917 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic18 _ _ fact755 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact918 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic18 _ _ fact756 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact919 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic18 _ _ fact757 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact920 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic18 _ _ fact758 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact921 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic18 _ _ fact759 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact922 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic18 _ _ fact762 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact923 : CompactSpace (sp7) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact924 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic18 _ _ fact766 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact925 : ¬(PrespectralSpace (sp7)) :=
  propLogic18 _ _ fact768 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact926 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic18 _ _ fact770 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact927 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic18 _ _ fact772 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact928 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2012 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact929 : ¬(Finite (sp7)) :=
  propLogic18 _ _ fact774 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact930 : Countable (sp7) :=
  propLogic16 _ _ fact776 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact931 : FirstCountableTopology (sp7) :=
  propLogic16 _ _ fact778 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact932 : SecondCountableTopology (sp7) :=
  propLogic16 _ _ fact780 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact933 : ¬(BaireSpace (sp7)) :=
  propLogic18 _ _ fact781 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact934 : T0Space (sp7) :=
  propLogic16 _ _ fact783 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact935 : TopologyByExample.TDSpace (sp37) :=
  propLogic87 _ _ _ Shared03.fact1044 fact870 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact936 : ¬(T1Space (sp58)) :=
  have _h2030 : Nonempty (sp74) := condition910
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp74)))
private theorem fact937 : ¬(T1Space (sp37)) :=
  propLogic53 _ _ _ fact936 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact938 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact939 : ¬(T2Space (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact940 : TopologyByExample.DSpace (sp58) :=
  propLogic16 _ _ fact752 («conditional_rule.open-extension-d-space» (X := (sp74)))
private theorem fact941 : TopologyByExample.DSpace (sp37) :=
  propLogic87 _ _ _ Shared03.fact206 fact940 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact942 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic50 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact943 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact944 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact945 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact946 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact947 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact948 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic53 _ _ _ fact886 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact949 : CompactSpace (sp37) :=
  propLogic87 _ _ _ Shared03.fact1025 fact888 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact950 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic53 _ _ _ fact890 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact951 : ¬(PrespectralSpace (sp37)) :=
  propLogic53 _ _ _ fact892 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact952 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic53 _ _ _ fact894 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact953 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic53 _ _ _ fact896 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact954 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact955 : ¬(Finite (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact956 : Countable (sp37) :=
  propLogic87 _ _ _ Shared03.fact1018 fact900 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact957 : FirstCountableTopology (sp37) :=
  propLogic87 _ _ _ Shared03.fact214 fact902 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact958 : SecondCountableTopology (sp37) :=
  propLogic87 _ _ _ Shared03.fact213 fact904 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact959 : ¬(BaireSpace (sp37)) :=
  propLogic50 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact960 : T0Space (sp37) :=
  propLogic87 _ _ _ Shared03.fact241 fact907 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact961 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic18 _ _ fact808 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition962 : Nonempty (sp49) := by
  have h2083 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h2083
  have h2082 : Nonempty (sp49) := inferInstance
  exact h2082
private theorem fact963 : ¬(T1Space (sp21)) :=
  have _h2084 : Nonempty (sp49) := condition962
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact964 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2087 : Nonempty (sp49) := condition962
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact965 : ¬(T2Space (sp21)) :=
  have _h2090 : Nonempty (sp49) := condition962
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact966 : TopologyByExample.DSpace (sp21) :=
  propLogic16 _ _ fact812 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact967 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic16 _ _ fact813 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact968 : TopologyByExample.SoberSpace (sp21) :=
  propLogic16 _ _ fact814 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact969 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic18 _ _ fact815 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact970 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic18 _ _ fact816 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact971 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic18 _ _ fact817 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact972 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic18 _ _ fact818 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact973 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic18 _ _ fact819 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact974 : CompactSpace (sp21) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact975 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic18 _ _ fact821 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact976 : ¬(PrespectralSpace (sp21)) :=
  propLogic18 _ _ fact822 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact977 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic18 _ _ fact823 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact978 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic18 _ _ fact824 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact979 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2119 : Nonempty (sp49) := condition962
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact980 : ¬(Finite (sp21)) :=
  propLogic18 _ _ fact826 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact981 : Countable (sp21) :=
  propLogic16 _ _ fact827 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact982 : FirstCountableTopology (sp21) :=
  propLogic16 _ _ fact828 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact983 : SecondCountableTopology (sp21) :=
  propLogic16 _ _ fact829 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact984 : ¬(BaireSpace (sp21)) :=
  propLogic18 _ _ fact830 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact985 : T0Space (sp21) :=
  propLogic16 _ _ fact831 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact986 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2134 : Nonempty (sp74) := condition910
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp74)))
private theorem fact987 : ¬(T2Space (sp58)) :=
  have _h2137 : Nonempty (sp74) := condition910
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp74)))
private theorem fact988 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic16 _ _ fact836 («conditional_rule.open-extension-well-filtered» (X := (sp74)))
private theorem fact989 : TopologyByExample.SoberSpace (sp58) :=
  propLogic16 _ _ fact837 («conditional_rule.open-extension-sober» (X := (sp74)))
private theorem fact990 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2144 : Nonempty (sp74) := condition910
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp74)))
private theorem fact991 : ¬(Finite (sp58)) :=
  propLogic18 _ _ fact843 («conditional_rule.open-extension-finite» (X := (sp74)))
private theorem fact992 : ¬(BaireSpace (sp58)) :=
  propLogic18 _ _ fact844 («conditional_rule.open-extension-baire» (X := (sp74)))
private theorem fact993 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1659 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact994 : ¬(T1Space (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1661 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact995 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1654 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact996 : ¬(T2Space (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1662 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact997 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1652 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact998 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1663 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact999 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1658 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic49 _ _ _ Shared01.fact1261 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic49 _ _ _ Shared01.fact1274 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic49 _ _ _ Shared01.fact1263 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic49 _ _ _ Shared01.fact1262 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1004 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1005 : ¬(CompactSpace (sp48)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1006 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1007 : ¬(PrespectralSpace (sp48)) :=
  propLogic49 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1008 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic52 _ _ _ Shared01.fact1268 Shared02.fact1647 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic49 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1010 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1664 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1011 : ¬(Finite (sp48)) :=
  propLogic49 _ _ _ Shared03.fact684 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1012 : Countable (sp48) :=
  propLogic52 _ _ _ Shared03.fact666 Shared02.fact1651 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1013 : FirstCountableTopology (sp48) :=
  propLogic52 _ _ _ Shared03.fact686 Shared02.fact1653 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1014 : SecondCountableTopology (sp48) :=
  propLogic52 _ _ _ Shared02.fact45 Shared02.fact1657 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1015 : ¬(BaireSpace (sp48)) :=
  propLogic49 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1016 : T0Space (sp48) :=
  propLogic52 _ _ _ Shared03.fact695 Shared02.fact1660 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1017 : TopologyByExample.TDSpace (sp75) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared03.fact90 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1018 : ¬(T1Space (sp75)) :=
  propLogic44 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1019 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1020 : ¬(T2Space (sp75)) :=
  propLogic44 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1021 : ¬(TopologyByExample.DSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1022 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1023 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1024 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic41 _ _ _ Shared01.fact1261 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1025 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic41 _ _ _ Shared01.fact1274 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1026 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic41 _ _ _ Shared01.fact1263 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1027 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic41 _ _ _ Shared01.fact1262 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1028 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1029 : ¬(CompactSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1030 : ¬(LocallyCompactSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1031 : ¬(PrespectralSpace (sp75)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1032 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared03.fact603 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1033 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1034 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1035 : ¬(Finite (sp75)) :=
  propLogic44 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1036 : Countable (sp75) :=
  propLogic55 _ _ _ Shared03.fact666 Shared03.fact80 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1037 : FirstCountableTopology (sp75) :=
  propLogic55 _ _ _ Shared03.fact686 Shared03.fact68 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1038 : SecondCountableTopology (sp75) :=
  propLogic55 _ _ _ Shared02.fact45 Shared03.fact81 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1039 : ¬(BaireSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1040 : T0Space (sp75) :=
  propLogic55 _ _ _ Shared03.fact695 Shared03.fact89 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1041 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1042 : ¬(T1Space (sp64)) :=
  propLogic51 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1043 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic51 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1044 : ¬(T2Space (sp64)) :=
  propLogic51 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1045 : TopologyByExample.DSpace (sp64) :=
  propLogic52 _ _ _ Shared02.fact1383 Shared03.fact208 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1046 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1047 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1048 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic51 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1049 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic51 _ _ _ Shared02.fact380 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1050 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic51 _ _ _ Shared02.fact319 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1051 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic51 _ _ _ Shared02.fact323 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1052 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1053 : ¬(CompactSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1054 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1055 : ¬(PrespectralSpace (sp64)) :=
  propLogic49 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1056 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic52 _ _ _ Shared01.fact1268 Shared01.fact1043 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic49 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic51 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1059 : ¬(Finite (sp64)) :=
  propLogic51 _ _ _ Shared02.fact361 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1060 : Countable (sp64) :=
  propLogic52 _ _ _ Shared03.fact666 Shared01.fact1049 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1061 : FirstCountableTopology (sp64) :=
  propLogic52 _ _ _ Shared03.fact686 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1062 : SecondCountableTopology (sp64) :=
  propLogic52 _ _ _ Shared02.fact45 Shared03.fact227 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1063 : ¬(BaireSpace (sp64)) :=
  propLogic51 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1064 : T0Space (sp64) :=
  propLogic52 _ _ _ Shared03.fact695 Shared03.fact243 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1065 : TopologyByExample.TDSpace (sp68) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared00.fact820 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1066 : ¬(T1Space (sp68)) :=
  propLogic44 _ _ _ Shared00.fact822 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1067 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic44 _ _ _ Shared00.fact813 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1068 : ¬(T2Space (sp68)) :=
  propLogic44 _ _ _ Shared00.fact823 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1069 : TopologyByExample.DSpace (sp68) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared00.fact810 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1070 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic44 _ _ _ Shared00.fact824 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1071 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic44 _ _ _ Shared00.fact818 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1072 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic44 _ _ _ Shared00.fact796 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1073 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic44 _ _ _ Shared00.fact816 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1074 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic44 _ _ _ Shared00.fact800 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1075 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic44 _ _ _ Shared00.fact804 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1076 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1077 : ¬(CompactSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1078 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1079 : ¬(PrespectralSpace (sp68)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1080 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared00.fact806 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1082 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic44 _ _ _ Shared00.fact825 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1083 : ¬(Finite (sp68)) :=
  propLogic44 _ _ _ Shared00.fact811 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1084 : Countable (sp68) :=
  propLogic55 _ _ _ Shared03.fact666 Shared00.fact809 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1085 : FirstCountableTopology (sp68) :=
  propLogic55 _ _ _ Shared03.fact686 Shared00.fact812 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1086 : SecondCountableTopology (sp68) :=
  propLogic55 _ _ _ Shared02.fact45 Shared00.fact817 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1087 : ¬(BaireSpace (sp68)) :=
  propLogic44 _ _ _ Shared00.fact803 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1088 : T0Space (sp68) :=
  propLogic55 _ _ _ Shared03.fact695 Shared00.fact821 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact1089 : TopologyByExample.TDSpace (sp80) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared03.fact1044 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1090 : T1Space (sp80) :=
  propLogic55 _ _ _ Shared03.fact675 Shared03.fact205 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1091 : ¬(TopologyByExample.KCSpace (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1092 : ¬(T2Space (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1093 : TopologyByExample.DSpace (sp80) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared03.fact206 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1094 : ¬(TopologyByExample.WellFilteredSpace (sp80)) :=
  propLogic44 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1095 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic44 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1100 : ¬(TopologyByExample.CoreCompactSpace (sp80)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1101 : ¬(CompactSpace (sp80)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1102 : ¬(LocallyCompactSpace (sp80)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1103 : ¬(PrespectralSpace (sp80)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1104 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared02.fact422 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1105 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic41 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1106 : ¬(ZeroDimensionalSpace (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1107 : ¬(Finite (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1108 : Countable (sp80) :=
  propLogic55 _ _ _ Shared03.fact666 Shared03.fact1018 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1109 : FirstCountableTopology (sp80) :=
  propLogic55 _ _ _ Shared03.fact686 Shared03.fact214 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1110 : SecondCountableTopology (sp80) :=
  propLogic55 _ _ _ Shared02.fact45 Shared03.fact213 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1111 : ¬(BaireSpace (sp80)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1112 : T0Space (sp80) :=
  propLogic55 _ _ _ Shared03.fact695 Shared03.fact241 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1113 : ¬(TopologyByExample.TDSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1114 : ¬(T1Space (sp72)) :=
  propLogic44 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1115 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic44 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1116 : ¬(T2Space (sp72)) :=
  propLogic44 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1117 : TopologyByExample.DSpace (sp72) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared03.fact207 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1118 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic55 _ _ _ Shared02.fact1398 Shared03.fact797 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1119 : TopologyByExample.SoberSpace (sp72) :=
  propLogic55 _ _ _ Shared03.fact677 Shared03.fact796 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1120 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic44 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1121 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic41 _ _ _ Shared01.fact1274 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1122 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic41 _ _ _ Shared01.fact1263 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1123 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic41 _ _ _ Shared01.fact1262 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1124 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1125 : ¬(CompactSpace (sp72)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1126 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1127 : ¬(PrespectralSpace (sp72)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1128 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared03.fact766 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1129 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic41 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1130 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic44 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1131 : ¬(Finite (sp72)) :=
  propLogic44 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1132 : Countable (sp72) :=
  propLogic55 _ _ _ Shared03.fact666 Shared03.fact215 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : FirstCountableTopology (sp72) :=
  propLogic55 _ _ _ Shared03.fact686 Shared03.fact217 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : SecondCountableTopology (sp72) :=
  propLogic55 _ _ _ Shared02.fact45 Shared03.fact216 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : ¬(BaireSpace (sp72)) :=
  propLogic41 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1136 : T0Space (sp72) :=
  propLogic55 _ _ _ Shared03.fact695 Shared03.fact242 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1137 : TopologyByExample.TDSpace (sp76) :=
  propLogic33 _ _ _ Shared03.fact1218 Shared02.fact1390 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1138 : Nonempty TopologyByExample.Pseudocircle := by
  have h2441 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h2441
private theorem fact1139 : ¬(T1Space (sp76)) :=
  have _h2442 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2443 : Nonempty ℚ := condition190
  propLogic50 _ _ _ Shared03.fact1220 («conditional_rule.product-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1140 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ Shared03.fact1205 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1141 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ fact1140 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1142 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact1143 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact1142 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1144 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic25 _ _ _ Shared03.fact1207 fact1143 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1145 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic66 _ _ _ fact1141 fact1144 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp76)) :=
  have _h2456 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2457 : Nonempty ℚ := condition190
  propLogic89 _ _ _ fact1145 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1147 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic9 _ _ Shared03.fact1210 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1148 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact1149 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic25 _ _ _ fact1147 fact1148 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1150 : ¬(T2Space (sp76)) :=
  have _h2464 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2465 : Nonempty ℚ := condition190
  propLogic50 _ _ _ fact1149 («conditional_rule.product-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1151 : TopologyByExample.DSpace (sp76) :=
  propLogic33 _ _ _ Shared03.fact1215 Shared02.fact1383 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1152 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic33 _ _ _ Shared03.fact1214 Shared02.fact1398 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1153 : TopologyByExample.SoberSpace (sp76) :=
  propLogic33 _ _ _ Shared03.fact1213 Shared03.fact677 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1154 : ¬(AlexandrovDiscrete (sp76)) :=
  have _h2474 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2475 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1261 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  have _h2478 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2479 : Nonempty ℚ := condition190
  propLogic86 _ _ _ _ _ Shared01.fact1274 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp76)) :=
  have _h2482 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2483 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1263 («conditional_rule.product-b-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp76)) :=
  have _h2486 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2487 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared01.fact1262 («conditional_rule.product-c-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1158 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  have _h2490 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2491 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact678 («conditional_rule.product-core-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1159 : ¬(CompactSpace (sp76)) :=
  have _h2494 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2495 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact688 («conditional_rule.product-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1160 : ¬(LocallyCompactSpace (sp76)) :=
  have _h2498 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2499 : Nonempty ℚ := condition190
  propLogic91 _ _ _ Shared03.fact659 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1161 : ¬(PrespectralSpace (sp76)) :=
  have _h2502 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2503 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared02.fact436 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1162 : TopologyByExample.CoherentSpace (sp76) :=
  have _h2506 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2507 : Nonempty ℚ := condition190
  propLogic175 _ _ _ _ _ Shared03.fact1210 Shared01.fact1268 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  have _h2510 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2511 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact689 («conditional_rule.product-noetherian» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp76)) :=
  have _h2514 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2515 : Nonempty ℚ := condition190
  propLogic50 _ _ _ fact1144 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1165 : ¬(Finite (sp76)) :=
  have _h2518 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2519 : Nonempty ℚ := condition190
  propLogic53 _ _ _ Shared03.fact684 («conditional_rule.product-finite» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1166 : Countable (sp76) :=
  propLogic33 _ _ _ Shared03.fact1211 Shared03.fact666 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1167 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic6 _ _ Shared03.fact1205 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1168 : FirstCountableTopology (sp76) :=
  propLogic33 _ _ _ fact1167 Shared03.fact686 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1169 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic6 _ _ Shared03.fact1210 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1170 : SecondCountableTopology (sp76) :=
  propLogic33 _ _ _ fact1169 Shared02.fact45 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1171 : ¬(BaireSpace (sp76)) :=
  have _h2532 : Nonempty TopologyByExample.Pseudocircle := condition1138
  have _h2533 : Nonempty ℚ := condition190
  propLogic92 _ _ _ _ _ _ _ Shared03.fact670 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1172 : T0Space (sp76) :=
  propLogic33 _ _ _ Shared03.fact1212 Shared03.fact695 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact1173 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1174 : ¬(T1Space (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1175 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1176 : ¬(T2Space (sp23)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1177 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1178 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic44 _ _ _ fact1177 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1179 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1180 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic44 _ _ _ fact1179 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1181 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1182 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic44 _ _ _ fact1181 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1183 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1184 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic10 _ _ Shared01.fact1274 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact1185 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic53 _ _ _ fact1184 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1186 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic44 _ _ _ fact1185 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1187 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic53 _ _ _ fact157 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1188 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic44 _ _ _ fact1187 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1189 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic53 _ _ _ fact159 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1190 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic44 _ _ _ fact1189 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1191 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic53 _ _ _ fact161 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1192 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic44 _ _ _ fact1191 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1193 : CompactSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact267 fact163 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1194 : CompactSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact1609 fact1193 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1195 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic53 _ _ _ fact165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1196 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic44 _ _ _ fact1195 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1197 : ¬(PrespectralSpace (sp60)) :=
  propLogic53 _ _ _ fact167 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1198 : ¬(PrespectralSpace (sp23)) :=
  propLogic44 _ _ _ fact1197 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1199 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact603 fact169 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1200 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact766 fact1199 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1201 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic53 _ _ _ fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1202 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic44 _ _ _ fact1201 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1203 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1204 : ¬(Finite (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1205 : Countable (sp79) :=
  propLogic2 _ _ Shared03.fact666 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact1206 : Countable (sp60) :=
  propLogic87 _ _ _ Shared03.fact80 fact1205 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1207 : Countable (sp23) :=
  propLogic55 _ _ _ Shared03.fact215 fact1206 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1208 : FirstCountableTopology (sp60) :=
  propLogic87 _ _ _ Shared03.fact68 fact176 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1209 : FirstCountableTopology (sp23) :=
  propLogic55 _ _ _ Shared03.fact217 fact1208 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1210 : SecondCountableTopology (sp79) :=
  propLogic2 _ _ Shared02.fact45 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact1211 : SecondCountableTopology (sp60) :=
  propLogic87 _ _ _ Shared03.fact81 fact1210 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1212 : SecondCountableTopology (sp23) :=
  propLogic55 _ _ _ Shared03.fact216 fact1211 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1213 : ¬(BaireSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1214 : ¬(BaireSpace (sp23)) :=
  propLogic44 _ _ _ fact1213 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1215 : T0Space (sp60) :=
  propLogic87 _ _ _ Shared03.fact89 fact181 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1216 : T0Space (sp23) :=
  propLogic55 _ _ _ Shared03.fact242 fact1215 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1217 : TopologyByExample.TDSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact90 fact146 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1218 : ¬(T1Space (sp60)) :=
  propLogic50 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1219 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1220 : ¬(T2Space (sp60)) :=
  propLogic50 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1221 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic53 _ _ _ fact154 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1223 : ¬(Finite (sp60)) :=
  propLogic50 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp79)))
private theorem fact1224 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic51 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1225 : ¬(T1Space (sp35)) :=
  propLogic51 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : ¬(T2Space (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : TopologyByExample.DSpace (sp79) :=
  propLogic2 _ _ Shared02.fact1383 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact1229 : TopologyByExample.DSpace (sp35) :=
  propLogic52 _ _ _ fact1228 Shared03.fact208 («conditional_rule.sum-d-space» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1230 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic51 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1231 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic51 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1232 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic51 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1233 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact380 («conditional_rule.sum-scott» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1234 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact319 («conditional_rule.sum-b-space» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1235 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact323 («conditional_rule.sum-c-space» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1236 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic49 _ _ _ fact161 («conditional_rule.sum-core-compact» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1237 : CompactSpace (sp35) :=
  propLogic52 _ _ _ fact163 Shared02.fact331 («conditional_rule.sum-compact» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1238 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic49 _ _ _ fact165 («conditional_rule.sum-locally-compact» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1239 : ¬(PrespectralSpace (sp35)) :=
  propLogic49 _ _ _ fact167 («conditional_rule.sum-compact-open-basis» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1240 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic52 _ _ _ fact169 Shared01.fact1043 («conditional_rule.sum-coherent» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1241 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic49 _ _ _ fact171 («conditional_rule.sum-noetherian» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1242 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1243 : ¬(Finite (sp35)) :=
  propLogic51 _ _ _ Shared02.fact361 («conditional_rule.sum-finite» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1244 : Countable (sp35) :=
  propLogic52 _ _ _ fact1205 Shared01.fact1049 («conditional_rule.sum-countable» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1245 : FirstCountableTopology (sp35) :=
  propLogic52 _ _ _ fact176 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1246 : SecondCountableTopology (sp35) :=
  propLogic52 _ _ _ fact1210 Shared03.fact227 («conditional_rule.sum-second-countable» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1247 : ¬(BaireSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1248 : T0Space (sp35) :=
  propLogic52 _ _ _ fact181 Shared03.fact243 («conditional_rule.sum-t0» (X := (sp79)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1249 : TopologyByExample.TDSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact1044 fact146 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1250 : ¬(T1Space (sp79)) :=
  have _h2693 : Nonempty ℚ := condition190
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact1251 : ¬(T1Space (sp69)) :=
  propLogic53 _ _ _ fact1250 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1252 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1253 : ¬(T2Space (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1254 : TopologyByExample.DSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact206 fact1228 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1255 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1256 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1257 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1258 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1259 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1260 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1261 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic53 _ _ _ fact161 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1262 : CompactSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact1025 fact163 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1263 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic53 _ _ _ fact165 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1264 : ¬(PrespectralSpace (sp69)) :=
  propLogic53 _ _ _ fact167 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1265 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic87 _ _ _ Shared02.fact422 fact169 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1266 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic53 _ _ _ fact171 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1268 : ¬(Finite (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1269 : Countable (sp69) :=
  propLogic87 _ _ _ Shared03.fact1018 fact1205 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1270 : FirstCountableTopology (sp69) :=
  propLogic87 _ _ _ Shared03.fact214 fact176 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1271 : SecondCountableTopology (sp69) :=
  propLogic87 _ _ _ Shared03.fact213 fact1210 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1272 : ¬(BaireSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1273 : T0Space (sp69) :=
  propLogic87 _ _ _ Shared03.fact241 fact181 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp79)))
private theorem fact1274 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1275 : ¬(T1Space (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1276 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic50 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1277 : ¬(T2Space (sp55)) :=
  propLogic50 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1278 : TopologyByExample.DSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact207 fact1228 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1279 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic2 _ _ Shared02.fact1398 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact1280 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact797 fact1279 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1281 : TopologyByExample.SoberSpace (sp79) :=
  propLogic2 _ _ Shared03.fact677 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact1282 : TopologyByExample.SoberSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact796 fact1281 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1283 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1284 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic53 _ _ _ fact1184 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1285 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic53 _ _ _ fact157 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1286 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic53 _ _ _ fact159 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1287 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic53 _ _ _ fact161 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1288 : CompactSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact1609 fact163 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1289 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic53 _ _ _ fact165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1290 : ¬(PrespectralSpace (sp55)) :=
  propLogic53 _ _ _ fact167 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1291 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact766 fact169 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1292 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic53 _ _ _ fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1293 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic50 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1294 : ¬(Finite (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1295 : Countable (sp55) :=
  propLogic87 _ _ _ Shared03.fact215 fact1205 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1296 : FirstCountableTopology (sp55) :=
  propLogic87 _ _ _ Shared03.fact217 fact176 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1297 : SecondCountableTopology (sp55) :=
  propLogic87 _ _ _ Shared03.fact216 fact1210 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1298 : ¬(BaireSpace (sp55)) :=
  propLogic53 _ _ _ fact179 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1299 : T0Space (sp55) :=
  propLogic87 _ _ _ Shared03.fact242 fact181 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact1300 : ¬(TopologyByExample.KCSpace (sp79)) :=
  have _h2793 : Nonempty ℚ := condition190
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1301 : ¬(T2Space (sp79)) :=
  have _h2796 : Nonempty ℚ := condition190
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp79)) :=
  have _h2799 : Nonempty ℚ := condition190
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1303 : ¬(Finite (sp79)) :=
  propLogic10 _ _ Shared03.fact684 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1304 : TopologyByExample.TDSpace (sp15) :=
  propLogic16 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1305 : Nonempty (sp41) := by
  have h2807 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h2807
  have h2806 : Nonempty (sp41) := inferInstance
  exact h2806
private theorem fact1306 : ¬(T1Space (sp15)) :=
  have _h2808 : Nonempty (sp41) := condition1305
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1307 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2811 : Nonempty (sp41) := condition1305
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1308 : ¬(T2Space (sp15)) :=
  have _h2814 : Nonempty (sp41) := condition1305
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1309 : TopologyByExample.DSpace (sp15) :=
  propLogic16 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1310 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic18 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1311 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic18 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1312 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic15 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1313 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic46 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1314 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic18 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1315 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic18 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1316 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic18 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1317 : ¬(CompactSpace (sp15)) :=
  propLogic18 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1318 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic18 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1319 : ¬(PrespectralSpace (sp15)) :=
  propLogic18 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1320 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic18 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1321 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic18 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1322 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2843 : Nonempty (sp41) := condition1305
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1323 : ¬(Finite (sp15)) :=
  propLogic18 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1324 : Countable (sp15) :=
  propLogic16 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1325 : ¬(FirstCountableTopology (sp15)) :=
  propLogic18 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1326 : ¬(SecondCountableTopology (sp15)) :=
  propLogic18 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1327 : BaireSpace (sp15) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1328 : T0Space (sp15) :=
  propLogic16 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1329 : TopologyByExample.TDSpace (sp14) :=
  propLogic16 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1330 : Nonempty (sp40) := by
  have h2861 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h2861
  have h2860 : Nonempty (sp40) := inferInstance
  exact h2860
private theorem fact1331 : ¬(T1Space (sp14)) :=
  have _h2862 : Nonempty (sp40) := condition1330
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1332 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2865 : Nonempty (sp40) := condition1330
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1333 : ¬(T2Space (sp14)) :=
  have _h2868 : Nonempty (sp40) := condition1330
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1334 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic18 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1335 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1336 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1337 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1338 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1339 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic18 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1340 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic18 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1341 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic18 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1342 : ¬(CompactSpace (sp14)) :=
  propLogic18 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1343 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic18 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1344 : ¬(PrespectralSpace (sp14)) :=
  propLogic18 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1345 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic16 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1346 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic18 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2897 : Nonempty (sp40) := condition1330
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1348 : ¬(Finite (sp14)) :=
  propLogic18 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1349 : Countable (sp14) :=
  propLogic16 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1350 : ¬(FirstCountableTopology (sp14)) :=
  propLogic18 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1351 : ¬(SecondCountableTopology (sp14)) :=
  propLogic18 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1352 : BaireSpace (sp14) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1353 : T0Space (sp14) :=
  propLogic16 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1354 : TopologyByExample.TDSpace (sp42) :=
  propLogic16 _ _ fact72 («conditional_rule.closed-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1355 : Nonempty (sp71) := by
  have h2915 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h2915
  have h2914 : Nonempty (sp71) := inferInstance
  exact h2914
private theorem fact1356 : ¬(T1Space (sp42)) :=
  have _h2916 : Nonempty (sp71) := condition1355
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1357 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h2919 : Nonempty (sp71) := condition1355
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1358 : ¬(T2Space (sp42)) :=
  have _h2922 : Nonempty (sp71) := condition1355
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1359 : TopologyByExample.DSpace (sp42) :=
  propLogic16 _ _ fact76 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1360 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic18 _ _ fact77 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1361 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic18 _ _ fact78 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1362 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic15 _ _ fact79 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1363 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic46 _ _ _ fact80 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1364 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic18 _ _ fact81 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1365 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic18 _ _ fact82 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1366 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic18 _ _ fact83 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1367 : ¬(CompactSpace (sp42)) :=
  propLogic18 _ _ fact84 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1368 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic18 _ _ fact85 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1369 : ¬(PrespectralSpace (sp42)) :=
  propLogic18 _ _ fact86 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1370 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic16 _ _ fact87 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1371 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic18 _ _ fact88 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1372 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h2951 : Nonempty (sp71) := condition1355
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1373 : ¬(Finite (sp42)) :=
  propLogic18 _ _ fact90 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1374 : Countable (sp42) :=
  propLogic16 _ _ fact91 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1375 : ¬(FirstCountableTopology (sp42)) :=
  propLogic18 _ _ fact92 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1376 : ¬(SecondCountableTopology (sp42)) :=
  propLogic18 _ _ fact93 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1377 : BaireSpace (sp42) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1378 : T0Space (sp42) :=
  propLogic16 _ _ fact95 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1379 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
private theorem fact1380 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic44 _ _ _ fact1379 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1381 : ¬(T1Space (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1382 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic41 _ _ _ Shared00.fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1383 : ¬(T2Space (sp47)) :=
  propLogic41 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1384 : T0Space (PrimeSpectrum ℤ) := inferInstance
private theorem fact1385 : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
private theorem fact1386 : TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ) :=
  propLogic6 _ _ fact1385 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (PrimeSpectrum ℤ)))
private theorem fact1387 : TopologyByExample.DSpace (PrimeSpectrum ℤ) :=
  propLogic33 _ _ _ fact1384 fact1386 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1388 : TopologyByExample.DSpace (sp47) :=
  propLogic55 _ _ _ Shared03.fact1092 fact1387 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1389 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic55 _ _ _ Shared03.fact1119 fact1386 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1390 : TopologyByExample.SoberSpace (sp47) :=
  propLogic55 _ _ _ Shared03.fact1111 fact1385 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1391 : ¬(AlexandrovDiscrete (PrimeSpectrum ℤ)) :=
  propLogic30 _ _ _ fact1384 fact1379 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (PrimeSpectrum ℤ)))
private theorem fact1392 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic44 _ _ _ fact1391 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1393 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
private theorem fact1394 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic44 _ _ _ fact1393 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1395 : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
private theorem fact1396 : ¬(TopologyByExample.BSpace (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1395 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic44 _ _ _ fact1396 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic44 _ _ _ fact1395 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1399 : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
private theorem fact1400 : PrespectralSpace (PrimeSpectrum ℤ) :=
  propLogic9 _ _ fact1399 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (PrimeSpectrum ℤ)))
private theorem fact1401 : LocallyCompactSpace (PrimeSpectrum ℤ) :=
  propLogic6 _ _ fact1400 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1402 : TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ) :=
  propLogic9 _ _ fact1401 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1403 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic55 _ _ _ Shared03.fact1104 fact1402 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1404 : CompactSpace (PrimeSpectrum ℤ) := inferInstance
private theorem fact1405 : CompactSpace (sp47) :=
  propLogic55 _ _ _ Shared03.fact1090 fact1404 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1406 : LocallyCompactSpace (sp47) :=
  propLogic55 _ _ _ Shared00.fact706 fact1401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1407 : PrespectralSpace (sp47) :=
  propLogic55 _ _ _ Shared00.fact685 fact1400 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1408 : TopologyByExample.CoherentSpace (PrimeSpectrum ℤ) :=
  propLogic9 _ _ fact1399 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (PrimeSpectrum ℤ)))
private theorem fact1409 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic55 _ _ _ Shared03.fact1453 fact1408 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic41 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic41 _ _ _ Shared00.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1412 : ¬(Finite (sp47)) :=
  propLogic41 _ _ _ Shared00.fact695 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1413 : ¬(Countable (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1414 : SecondCountableTopology (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.secondCountableTopology
private theorem fact1415 : FirstCountableTopology (PrimeSpectrum ℤ) :=
  propLogic9 _ _ fact1414 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (PrimeSpectrum ℤ)))
private theorem fact1416 : FirstCountableTopology (sp47) :=
  propLogic55 _ _ _ Shared03.fact1097 fact1415 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1417 : ¬(SecondCountableTopology (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1418 : BaireSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.baireSpace
private theorem fact1419 : BaireSpace (sp47) :=
  propLogic55 _ _ _ Shared03.fact1083 fact1418 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1420 : T0Space (sp47) :=
  propLogic55 _ _ _ Shared03.fact1115 fact1384 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1421 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic18 _ _ fact209 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1422 : ¬(T1Space (sp16)) :=
  have _h3034 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1423 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3037 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1424 : ¬(T2Space (sp16)) :=
  have _h3040 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1425 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic18 _ _ fact213 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1426 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic18 _ _ fact214 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1427 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic18 _ _ fact215 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1428 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic15 _ _ fact218 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1429 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic46 _ _ _ fact220 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1430 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic18 _ _ fact222 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1431 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic18 _ _ fact224 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1432 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic18 _ _ fact225 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1433 : ¬(CompactSpace (sp16)) :=
  propLogic18 _ _ fact227 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1434 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic18 _ _ fact228 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1435 : ¬(PrespectralSpace (sp16)) :=
  propLogic18 _ _ fact230 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1436 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic18 _ _ fact231 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1437 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic18 _ _ fact233 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1438 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3069 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1439 : ¬(Finite (sp16)) :=
  propLogic18 _ _ fact237 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1440 : ¬(Countable (sp16)) :=
  propLogic18 _ _ fact239 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1441 : FirstCountableTopology (sp16) :=
  propLogic16 _ _ fact240 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1442 : SecondCountableTopology (sp16) :=
  propLogic16 _ _ fact242 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1443 : BaireSpace (sp16) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1444 : T0Space (sp16) :=
  propLogic16 _ _ fact244 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1445 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic18 _ _ fact269 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1446 : ¬(T1Space (sp8)) :=
  have _h3086 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1447 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3089 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1448 : ¬(T2Space (sp8)) :=
  have _h3092 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1449 : TopologyByExample.DSpace (sp8) :=
  propLogic16 _ _ fact274 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1450 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic18 _ _ fact275 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1451 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic18 _ _ fact276 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1452 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic15 _ _ fact277 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1453 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic46 _ _ _ fact278 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1454 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic18 _ _ fact279 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1455 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic18 _ _ fact280 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1456 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic18 _ _ fact283 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1457 : ¬(CompactSpace (sp8)) :=
  propLogic18 _ _ fact285 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1458 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic18 _ _ fact287 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1459 : ¬(PrespectralSpace (sp8)) :=
  propLogic18 _ _ fact289 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1460 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic18 _ _ fact291 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic18 _ _ fact293 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3121 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1463 : ¬(Finite (sp8)) :=
  propLogic18 _ _ fact295 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1464 : ¬(Countable (sp8)) :=
  propLogic18 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1465 : FirstCountableTopology (sp8) :=
  propLogic16 _ _ fact299 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1466 : SecondCountableTopology (sp8) :=
  propLogic16 _ _ fact301 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1467 : BaireSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1468 : T0Space (sp8) :=
  propLogic16 _ _ fact304 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1469 : TopologyByExample.TDSpace (sp28) :=
  propLogic16 _ _ fact329 («conditional_rule.closed-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1470 : Nonempty (sp59) := by
  have h3139 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h3139
  have h3138 : Nonempty (sp59) := inferInstance
  exact h3138
private theorem fact1471 : ¬(T1Space (sp28)) :=
  have _h3140 : Nonempty (sp59) := condition1470
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h3143 : Nonempty (sp59) := condition1470
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1473 : ¬(T2Space (sp28)) :=
  have _h3146 : Nonempty (sp59) := condition1470
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1474 : TopologyByExample.DSpace (sp28) :=
  propLogic16 _ _ fact333 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1475 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic18 _ _ fact334 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1476 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic18 _ _ fact335 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic15 _ _ fact336 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1478 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic46 _ _ _ fact337 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic18 _ _ fact338 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1480 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic18 _ _ fact339 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1481 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic18 _ _ fact340 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1482 : ¬(CompactSpace (sp28)) :=
  propLogic18 _ _ fact341 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1483 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic18 _ _ fact342 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1484 : ¬(PrespectralSpace (sp28)) :=
  propLogic18 _ _ fact343 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1485 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ fact344 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic18 _ _ fact345 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h3175 : Nonempty (sp59) := condition1470
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1488 : ¬(Finite (sp28)) :=
  propLogic18 _ _ fact347 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1489 : ¬(Countable (sp28)) :=
  propLogic18 _ _ fact348 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1490 : FirstCountableTopology (sp28) :=
  propLogic16 _ _ fact349 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1491 : SecondCountableTopology (sp28) :=
  propLogic16 _ _ fact350 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1492 : BaireSpace (sp28) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1493 : T0Space (sp28) :=
  propLogic16 _ _ fact352 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1494 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic10 _ _ fact390 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1495 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic10 _ _ fact395 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1496 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1495 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1497 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic10 _ _ fact406 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1498 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1497 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1499 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1500 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h3204 : Nonempty (sp46) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1501 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic12 _ _ fact1500 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1502 : ¬(T2Space (sp2)) :=
  propLogic31 _ _ _ fact1499 fact1501 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1503 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic10 _ _ fact396 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1504 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic10 _ _ fact397 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1505 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ fact398 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1506 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic130 _ _ _ fact399 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1507 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic10 _ _ fact400 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1508 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic10 _ _ fact401 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1509 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic10 _ _ fact402 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1510 : CompactSpace (sp2) :=
  propLogic2 _ _ fact403 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1511 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic10 _ _ fact404 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1512 : ¬(PrespectralSpace (sp2)) :=
  propLogic10 _ _ fact405 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic10 _ _ fact407 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1514 : ¬(TopologyByExample.CountableDimensionalSpace (sp46)) :=
  propLogic51 _ _ _ Shared02.fact1328 («conditional_rule.sum-countable-dimensional» (X := (ℚ)) (Y := (sp51)))
private theorem fact1515 : ¬(TopologyByExample.CountableDimensionalSpace (sp18)) :=
  propLogic18 _ _ fact1514 («conditional_rule.open-extension-countable-dimensional» (X := (sp46)))
private theorem fact1516 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic10 _ _ fact1515 («conditional_rule.closed-extension-countable-dimensional» (X := (sp18)))
private theorem fact1517 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic3 _ _ fact1516 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp2)))
private theorem fact1518 : ¬(Finite (sp2)) :=
  propLogic10 _ _ fact409 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1519 : ¬(Countable (sp2)) :=
  propLogic10 _ _ fact410 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1520 : FirstCountableTopology (sp2) :=
  propLogic2 _ _ fact411 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1521 : SecondCountableTopology (sp2) :=
  propLogic2 _ _ fact412 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1522 : BaireSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1523 : T0Space (sp2) :=
  propLogic2 _ _ fact414 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1524 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic10 _ _ fact440 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1525 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact1524 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1526 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic10 _ _ fact457 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1527 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact1526 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1528 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp10)))
private theorem fact1529 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have _h3263 : Nonempty (sp34) := condition442
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp34)))
private theorem fact1530 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic12 _ _ fact1529 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp10)))
private theorem fact1531 : ¬(T2Space (sp1)) :=
  propLogic31 _ _ _ fact1528 fact1530 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1532 : TopologyByExample.DSpace (sp1) :=
  propLogic2 _ _ fact446 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1533 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic10 _ _ fact447 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1534 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic10 _ _ fact448 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1535 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic12 _ _ fact449 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1536 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic130 _ _ _ fact450 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1537 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic10 _ _ fact451 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1538 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic10 _ _ fact452 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1539 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic10 _ _ fact453 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1540 : CompactSpace (sp1) :=
  propLogic2 _ _ fact454 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1541 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic10 _ _ fact455 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1542 : ¬(PrespectralSpace (sp1)) :=
  propLogic10 _ _ fact456 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic10 _ _ fact458 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1544 : PreconnectedSpace (sp1) :=
  propLogic9 _ _ fact1528 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1545 : ¬(IndiscreteTopology (sp1)) :=
  propLogic1 _ _ fact1543 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp1)))
private theorem fact1546 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic25 _ _ _ fact1544 fact1545 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1547 : ¬(Finite (sp1)) :=
  propLogic10 _ _ fact460 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1548 : ¬(Countable (sp1)) :=
  propLogic10 _ _ fact461 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1549 : FirstCountableTopology (sp1) :=
  propLogic2 _ _ fact462 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1550 : SecondCountableTopology (sp1) :=
  propLogic2 _ _ fact463 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1551 : BaireSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1552 : T0Space (sp1) :=
  propLogic2 _ _ fact465 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1553 : TopologyByExample.TDSpace (sp13) :=
  propLogic16 _ _ fact467 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1554 : Nonempty (CofiniteTopology ℕ) := by
  have h3314 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3314
  have h3313 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3314
    exact (inferInstance))
  exact h3313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1555 : Nonempty (sp38) := by
  have h3315 : Nonempty (CofiniteTopology ℕ) := condition1554
  let : Nonempty (CofiniteTopology ℕ) := h3315
  have h3312 : Nonempty (sp38) := inferInstance
  exact h3312
private theorem fact1556 : ¬(T1Space (sp13)) :=
  have _h3316 : Nonempty (sp38) := condition1555
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3319 : Nonempty (sp38) := condition1555
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1558 : ¬(T2Space (sp13)) :=
  have _h3322 : Nonempty (sp38) := condition1555
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1559 : TopologyByExample.DSpace (sp13) :=
  propLogic16 _ _ fact473 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1560 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic18 _ _ fact474 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1561 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic18 _ _ fact475 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1562 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic15 _ _ fact476 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1563 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic46 _ _ _ fact477 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1564 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic18 _ _ fact478 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1565 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic18 _ _ fact479 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1566 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic18 _ _ fact481 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1567 : CompactSpace (sp13) :=
  propLogic16 _ _ fact483 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1568 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic18 _ _ fact485 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1569 : ¬(PrespectralSpace (sp13)) :=
  propLogic18 _ _ fact487 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1570 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic18 _ _ fact489 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1571 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic18 _ _ fact491 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1572 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3351 : Nonempty (sp38) := condition1555
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1573 : ¬(Finite (sp13)) :=
  propLogic18 _ _ fact493 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1574 : ¬(Countable (sp13)) :=
  propLogic18 _ _ fact495 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1575 : FirstCountableTopology (sp13) :=
  propLogic16 _ _ fact497 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1576 : SecondCountableTopology (sp13) :=
  propLogic16 _ _ fact499 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1577 : BaireSpace (sp13) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1578 : T0Space (sp13) :=
  propLogic16 _ _ fact502 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1579 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic18 _ _ Shared02.fact1335 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1580 : ¬(T1Space (sp20)) :=
  have _h3368 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1581 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3371 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1582 : ¬(T2Space (sp20)) :=
  have _h3374 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1583 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic18 _ _ Shared02.fact1329 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1584 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic18 _ _ Shared02.fact1340 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1585 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic18 _ _ Shared02.fact1333 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1586 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ fact217 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1587 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic46 _ _ _ fact219 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1588 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact221 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1589 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic18 _ _ fact223 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1590 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic16 _ _ Shared02.fact1323 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1591 : ¬(CompactSpace (sp20)) :=
  propLogic18 _ _ fact226 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1592 : LocallyCompactSpace (sp20) :=
  propLogic16 _ _ Shared02.fact1332 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1593 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ fact229 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1594 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic18 _ _ Shared02.fact1319 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1595 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact232 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1596 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3403 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1597 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact236 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1598 : ¬(Countable (sp20)) :=
  propLogic18 _ _ fact238 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1599 : FirstCountableTopology (sp20) :=
  propLogic16 _ _ Shared02.fact1330 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1600 : SecondCountableTopology (sp20) :=
  propLogic16 _ _ fact241 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1601 : BaireSpace (sp20) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1602 : T0Space (sp20) :=
  propLogic16 _ _ Shared02.fact1336 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1603 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic10 _ _ fact563 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1604 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic10 _ _ fact568 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1605 : ¬(T1Space (sp5)) :=
  propLogic3 _ _ fact1604 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1606 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic10 _ _ fact579 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1607 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic3 _ _ fact1606 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1608 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp24)))
private theorem fact1609 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp24)) :=
  have _h3432 : Nonempty (sp51) := condition564
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp51)))
private theorem fact1610 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic12 _ _ fact1609 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp24)))
private theorem fact1611 : ¬(T2Space (sp5)) :=
  propLogic31 _ _ _ fact1608 fact1610 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1612 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic10 _ _ fact569 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1613 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic10 _ _ fact570 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1614 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic12 _ _ fact571 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1615 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic130 _ _ _ fact572 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1616 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic10 _ _ fact573 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1617 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic10 _ _ fact574 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1618 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic2 _ _ fact575 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1619 : CompactSpace (sp5) :=
  propLogic2 _ _ fact576 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1620 : LocallyCompactSpace (sp5) :=
  propLogic2 _ _ fact577 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1621 : ¬(PrespectralSpace (sp5)) :=
  propLogic10 _ _ fact578 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1622 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic10 _ _ fact580 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1623 : ¬(TopologyByExample.CountableDimensionalSpace (sp24)) :=
  propLogic18 _ _ Shared02.fact1328 («conditional_rule.open-extension-countable-dimensional» (X := (sp51)))
private theorem fact1624 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic10 _ _ fact1623 («conditional_rule.closed-extension-countable-dimensional» (X := (sp24)))
private theorem fact1625 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic3 _ _ fact1624 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp5)))
private theorem fact1626 : ¬(Finite (sp5)) :=
  propLogic10 _ _ fact582 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1627 : ¬(Countable (sp5)) :=
  propLogic10 _ _ fact583 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1628 : FirstCountableTopology (sp5) :=
  propLogic2 _ _ fact584 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1629 : SecondCountableTopology (sp5) :=
  propLogic2 _ _ fact585 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1630 : BaireSpace (sp5) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1631 : T0Space (sp5) :=
  propLogic2 _ _ fact587 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1632 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic18 _ _ fact613 («conditional_rule.closed-extension-t-d» (X := (sp73)))
private theorem fact1633 : ¬(T1Space (sp54)) :=
  have _h3479 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1634 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h3482 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1635 : ¬(T2Space (sp54)) :=
  have _h3485 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1636 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic18 _ _ fact617 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1637 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic18 _ _ fact618 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1638 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic18 _ _ fact619 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1639 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic15 _ _ fact620 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1640 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic46 _ _ _ fact621 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1641 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic18 _ _ fact622 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1642 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic18 _ _ fact623 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1643 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic18 _ _ fact624 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1644 : ¬(CompactSpace (sp54)) :=
  propLogic18 _ _ fact625 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1645 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic18 _ _ fact626 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1646 : ¬(PrespectralSpace (sp54)) :=
  propLogic18 _ _ fact627 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1647 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic16 _ _ fact628 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1648 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic18 _ _ fact629 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1649 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h3514 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1650 : ¬(Finite (sp54)) :=
  propLogic18 _ _ fact631 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1651 : ¬(Countable (sp54)) :=
  propLogic18 _ _ fact632 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1652 : FirstCountableTopology (sp54) :=
  propLogic16 _ _ fact633 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1653 : SecondCountableTopology (sp54) :=
  propLogic16 _ _ fact634 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1654 : BaireSpace (sp54) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1655 : T0Space (sp54) :=
  propLogic16 _ _ fact636 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1656 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic10 _ _ fact637 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1657 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic10 _ _ fact642 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1658 : ¬(T1Space (sp26)) :=
  propLogic3 _ _ fact1657 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp26)))
private theorem fact1659 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic10 _ _ fact643 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1660 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic1 _ _ fact1659 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp26)))
private theorem fact1661 : TopologyByExample.PathPreconnectedSpace (sp26) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp56)))
private theorem fact1662 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp56)) :=
  have _h3543 : Nonempty (sp73) := condition638
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp73)))
private theorem fact1663 : ¬(TopologyByExample.ArcConnectedSpace (sp26)) :=
  propLogic12 _ _ fact1662 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp56)))
private theorem fact1664 : ¬(T2Space (sp26)) :=
  propLogic31 _ _ _ fact1661 fact1663 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp26)))
private theorem fact1665 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic10 _ _ fact644 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1666 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic12 _ _ fact645 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1667 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic130 _ _ _ fact646 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1668 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic10 _ _ fact647 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1669 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic10 _ _ fact648 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1670 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic10 _ _ fact649 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1671 : CompactSpace (sp26) :=
  propLogic2 _ _ fact650 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1672 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic10 _ _ fact651 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1673 : ¬(PrespectralSpace (sp26)) :=
  propLogic10 _ _ fact652 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1674 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic2 _ _ fact653 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1675 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic10 _ _ fact654 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1676 : ¬(TopologyByExample.CountableDimensionalSpace (sp73)) :=
  propLogic44 _ _ _ Shared02.fact1327 («conditional_rule.sum-countable-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1677 : ¬(TopologyByExample.CountableDimensionalSpace (sp56)) :=
  propLogic18 _ _ fact1676 («conditional_rule.open-extension-countable-dimensional» (X := (sp73)))
private theorem fact1678 : ¬(TopologyByExample.CountableDimensionalSpace (sp26)) :=
  propLogic10 _ _ fact1677 («conditional_rule.closed-extension-countable-dimensional» (X := (sp56)))
private theorem fact1679 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic3 _ _ fact1678 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp26)))
private theorem fact1680 : ¬(Finite (sp26)) :=
  propLogic10 _ _ fact656 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1681 : ¬(Countable (sp26)) :=
  propLogic10 _ _ fact657 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1682 : FirstCountableTopology (sp26) :=
  propLogic2 _ _ fact658 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1683 : SecondCountableTopology (sp26) :=
  propLogic2 _ _ fact659 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1684 : BaireSpace (sp26) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1685 : T0Space (sp26) :=
  propLogic2 _ _ fact661 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1686 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic18 _ _ fact748 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1687 : ¬(T1Space (sp6)) :=
  have _h3592 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1688 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h3595 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1689 : ¬(T2Space (sp6)) :=
  have _h3598 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1690 : TopologyByExample.DSpace (sp6) :=
  propLogic16 _ _ fact753 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1691 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic18 _ _ fact754 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1692 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic18 _ _ fact755 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1693 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic15 _ _ fact756 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1694 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic46 _ _ _ fact757 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1695 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic18 _ _ fact758 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1696 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic18 _ _ fact759 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1697 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic18 _ _ fact762 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1698 : ¬(CompactSpace (sp6)) :=
  propLogic18 _ _ fact764 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1699 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic18 _ _ fact766 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1700 : ¬(PrespectralSpace (sp6)) :=
  propLogic18 _ _ fact768 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1701 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic18 _ _ fact770 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1702 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic18 _ _ fact772 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1703 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h3627 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1704 : ¬(Finite (sp6)) :=
  propLogic18 _ _ fact774 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1705 : Countable (sp6) :=
  propLogic16 _ _ fact776 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1706 : FirstCountableTopology (sp6) :=
  propLogic16 _ _ fact778 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1707 : SecondCountableTopology (sp6) :=
  propLogic16 _ _ fact780 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1708 : BaireSpace (sp6) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1709 : T0Space (sp6) :=
  propLogic16 _ _ fact783 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1710 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic10 _ _ fact909 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1711 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1710 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1712 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic10 _ _ fact926 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1713 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1712 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1714 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1715 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h3654 : Nonempty (sp31) := condition911
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp31)))
private theorem fact1716 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic12 _ _ fact1715 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1717 : ¬(T2Space (sp0)) :=
  propLogic31 _ _ _ fact1714 fact1716 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1718 : TopologyByExample.DSpace (sp0) :=
  propLogic2 _ _ fact915 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1719 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic10 _ _ fact916 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1720 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic10 _ _ fact917 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1721 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic12 _ _ fact918 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1722 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic130 _ _ _ fact919 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1723 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic10 _ _ fact920 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1724 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic10 _ _ fact921 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1725 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic10 _ _ fact922 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1726 : CompactSpace (sp0) :=
  propLogic2 _ _ fact923 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1727 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic10 _ _ fact924 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1728 : ¬(PrespectralSpace (sp0)) :=
  propLogic10 _ _ fact925 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1729 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic10 _ _ fact927 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1730 : PreconnectedSpace (sp0) :=
  propLogic9 _ _ fact1714 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1731 : ¬(IndiscreteTopology (sp0)) :=
  propLogic1 _ _ fact1729 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp0)))
private theorem fact1732 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic25 _ _ _ fact1730 fact1731 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1733 : ¬(Finite (sp0)) :=
  propLogic10 _ _ fact929 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1734 : Countable (sp0) :=
  propLogic2 _ _ fact930 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1735 : FirstCountableTopology (sp0) :=
  propLogic2 _ _ fact931 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1736 : SecondCountableTopology (sp0) :=
  propLogic2 _ _ fact932 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1737 : BaireSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1738 : T0Space (sp0) :=
  propLogic2 _ _ fact934 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1739 : TopologyByExample.TDSpace (sp11) :=
  propLogic16 _ _ fact935 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1740 : Nonempty (sp37) := by
  have h3704 : Nonempty (CofiniteTopology ℕ) := condition1554
  let : Nonempty (CofiniteTopology ℕ) := h3704
  have h3703 : Nonempty (sp37) := inferInstance
  exact h3703
private theorem fact1741 : ¬(T1Space (sp11)) :=
  have _h3705 : Nonempty (sp37) := condition1740
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1742 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h3708 : Nonempty (sp37) := condition1740
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1743 : ¬(T2Space (sp11)) :=
  have _h3711 : Nonempty (sp37) := condition1740
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1744 : TopologyByExample.DSpace (sp11) :=
  propLogic16 _ _ fact941 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1745 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic18 _ _ fact942 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1746 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic18 _ _ fact943 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1747 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic15 _ _ fact944 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1748 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic46 _ _ _ fact945 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1749 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic18 _ _ fact946 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1750 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic18 _ _ fact947 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1751 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic18 _ _ fact948 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1752 : CompactSpace (sp11) :=
  propLogic16 _ _ fact949 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1753 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic18 _ _ fact950 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1754 : ¬(PrespectralSpace (sp11)) :=
  propLogic18 _ _ fact951 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1755 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic18 _ _ fact952 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1756 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic18 _ _ fact953 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1757 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h3740 : Nonempty (sp37) := condition1740
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1758 : ¬(Finite (sp11)) :=
  propLogic18 _ _ fact955 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1759 : Countable (sp11) :=
  propLogic16 _ _ fact956 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1760 : FirstCountableTopology (sp11) :=
  propLogic16 _ _ fact957 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1761 : SecondCountableTopology (sp11) :=
  propLogic16 _ _ fact958 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1762 : BaireSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1763 : T0Space (sp11) :=
  propLogic16 _ _ fact960 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1764 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic18 _ _ fact1041 («conditional_rule.closed-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1765 : Nonempty (sp64) := by
  have h3758 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h3758
  have h3757 : Nonempty (sp64) := inferInstance
  exact h3757
private theorem fact1766 : ¬(T1Space (sp33)) :=
  have _h3759 : Nonempty (sp64) := condition1765
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1767 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3762 : Nonempty (sp64) := condition1765
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1768 : ¬(T2Space (sp33)) :=
  have _h3765 : Nonempty (sp64) := condition1765
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1769 : TopologyByExample.DSpace (sp33) :=
  propLogic16 _ _ fact1045 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1770 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ fact1046 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1771 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ fact1047 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1772 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic15 _ _ fact1048 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1773 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic46 _ _ _ fact1049 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1774 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ fact1050 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1775 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ fact1051 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1776 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic18 _ _ fact1052 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1777 : ¬(CompactSpace (sp33)) :=
  propLogic18 _ _ fact1053 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1778 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic18 _ _ fact1054 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1779 : ¬(PrespectralSpace (sp33)) :=
  propLogic18 _ _ fact1055 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1780 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic16 _ _ fact1056 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1781 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ fact1057 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1782 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3794 : Nonempty (sp64) := condition1765
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1783 : ¬(Finite (sp33)) :=
  propLogic18 _ _ fact1059 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1784 : Countable (sp33) :=
  propLogic16 _ _ fact1060 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1785 : FirstCountableTopology (sp33) :=
  propLogic16 _ _ fact1061 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1786 : SecondCountableTopology (sp33) :=
  propLogic16 _ _ fact1062 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1787 : BaireSpace (sp33) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1788 : T0Space (sp33) :=
  propLogic16 _ _ fact1064 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1789 : TopologyByExample.TDSpace (sp67) :=
  propLogic16 _ _ fact1089 («conditional_rule.closed-extension-t-d» (X := (sp80)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1790 : Nonempty (sp80) := by
  have h3812 : Nonempty ℚ := condition190
  let : Nonempty ℚ := h3812
  have h3811 : Nonempty (sp80) := inferInstance
  exact h3811
private theorem fact1791 : ¬(T1Space (sp67)) :=
  have _h3813 : Nonempty (sp80) := condition1790
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp80)))
private theorem fact1792 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h3816 : Nonempty (sp80) := condition1790
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp80)))
private theorem fact1793 : ¬(T2Space (sp67)) :=
  have _h3819 : Nonempty (sp80) := condition1790
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp80)))
private theorem fact1794 : TopologyByExample.DSpace (sp67) :=
  propLogic16 _ _ fact1093 («conditional_rule.closed-extension-d-space» (X := (sp80)))
private theorem fact1795 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic18 _ _ fact1094 («conditional_rule.closed-extension-well-filtered» (X := (sp80)))
private theorem fact1796 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic18 _ _ fact1095 («conditional_rule.closed-extension-sober» (X := (sp80)))
private theorem fact1797 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic15 _ _ fact1096 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp80)))
private theorem fact1798 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic46 _ _ _ fact1097 («conditional_rule.closed-extension-scott» (X := (sp80)))
private theorem fact1799 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic18 _ _ fact1098 («conditional_rule.closed-extension-b-space» (X := (sp80)))
private theorem fact1800 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic18 _ _ fact1099 («conditional_rule.closed-extension-c-space» (X := (sp80)))
private theorem fact1801 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic18 _ _ fact1100 («conditional_rule.closed-extension-core-compact» (X := (sp80)))
private theorem fact1802 : ¬(CompactSpace (sp67)) :=
  propLogic18 _ _ fact1101 («conditional_rule.closed-extension-compact» (X := (sp80)))
private theorem fact1803 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic18 _ _ fact1102 («conditional_rule.closed-extension-locally-compact» (X := (sp80)))
private theorem fact1804 : ¬(PrespectralSpace (sp67)) :=
  propLogic18 _ _ fact1103 («conditional_rule.closed-extension-compact-open-basis» (X := (sp80)))
private theorem fact1805 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic16 _ _ fact1104 («conditional_rule.closed-extension-coherent» (X := (sp80)))
private theorem fact1806 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic18 _ _ fact1105 («conditional_rule.closed-extension-noetherian» (X := (sp80)))
private theorem fact1807 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h3848 : Nonempty (sp80) := condition1790
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp80)))
private theorem fact1808 : ¬(Finite (sp67)) :=
  propLogic18 _ _ fact1107 («conditional_rule.closed-extension-finite» (X := (sp80)))
private theorem fact1809 : Countable (sp67) :=
  propLogic16 _ _ fact1108 («conditional_rule.closed-extension-countable» (X := (sp80)))
private theorem fact1810 : FirstCountableTopology (sp67) :=
  propLogic16 _ _ fact1109 («conditional_rule.closed-extension-first-countable» (X := (sp80)))
private theorem fact1811 : SecondCountableTopology (sp67) :=
  propLogic16 _ _ fact1110 («conditional_rule.closed-extension-second-countable» (X := (sp80)))
private theorem fact1812 : BaireSpace (sp67) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp80)))
private theorem fact1813 : T0Space (sp67) :=
  propLogic16 _ _ fact1112 («conditional_rule.closed-extension-t0» (X := (sp80)))
private theorem fact1814 : TopologyByExample.TDSpace (sp77) :=
  propLogic2 _ _ Shared02.fact1390 («conditional_rule.closed-extension-t-d» (X := (ℚ)))
private theorem fact1815 : ¬(T1Space (sp77)) :=
  have _h3865 : Nonempty ℚ := condition190
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact1816 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h3868 : Nonempty ℚ := condition190
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℚ)))
private theorem fact1817 : ¬(T2Space (sp77)) :=
  have _h3871 : Nonempty ℚ := condition190
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact1818 : TopologyByExample.DSpace (sp77) :=
  propLogic2 _ _ Shared02.fact1383 («conditional_rule.closed-extension-d-space» (X := (ℚ)))
private theorem fact1819 : TopologyByExample.WellFilteredSpace (sp77) :=
  propLogic2 _ _ Shared02.fact1398 («conditional_rule.closed-extension-well-filtered» (X := (ℚ)))
private theorem fact1820 : TopologyByExample.SoberSpace (sp77) :=
  propLogic2 _ _ Shared03.fact677 («conditional_rule.closed-extension-sober» (X := (ℚ)))
private theorem fact1821 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic12 _ _ Shared01.fact1261 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℚ)))
private theorem fact1822 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic130 _ _ _ Shared01.fact1274 («conditional_rule.closed-extension-scott» (X := (ℚ)))
private theorem fact1823 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic10 _ _ Shared01.fact1263 («conditional_rule.closed-extension-b-space» (X := (ℚ)))
private theorem fact1824 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic10 _ _ Shared01.fact1262 («conditional_rule.closed-extension-c-space» (X := (ℚ)))
private theorem fact1825 : ¬(TopologyByExample.CoreCompactSpace (sp77)) :=
  propLogic10 _ _ Shared03.fact678 («conditional_rule.closed-extension-core-compact» (X := (ℚ)))
private theorem fact1826 : ¬(CompactSpace (sp77)) :=
  propLogic10 _ _ Shared03.fact688 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact1827 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic10 _ _ Shared03.fact659 («conditional_rule.closed-extension-locally-compact» (X := (ℚ)))
private theorem fact1828 : ¬(PrespectralSpace (sp77)) :=
  propLogic10 _ _ Shared02.fact436 («conditional_rule.closed-extension-compact-open-basis» (X := (ℚ)))
private theorem fact1829 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic2 _ _ Shared01.fact1268 («conditional_rule.closed-extension-coherent» (X := (ℚ)))
private theorem fact1830 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic10 _ _ Shared03.fact689 («conditional_rule.closed-extension-noetherian» (X := (ℚ)))
private theorem fact1831 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h3900 : Nonempty ℚ := condition190
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1832 : ¬(Finite (sp77)) :=
  propLogic10 _ _ Shared03.fact684 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact1833 : Countable (sp77) :=
  propLogic2 _ _ Shared03.fact666 («conditional_rule.closed-extension-countable» (X := (ℚ)))
private theorem fact1834 : FirstCountableTopology (sp77) :=
  propLogic2 _ _ Shared03.fact686 («conditional_rule.closed-extension-first-countable» (X := (ℚ)))
private theorem fact1835 : SecondCountableTopology (sp77) :=
  propLogic2 _ _ Shared02.fact45 («conditional_rule.closed-extension-second-countable» (X := (ℚ)))
private theorem fact1836 : BaireSpace (sp77) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (ℚ)))
private theorem fact1837 : T0Space (sp77) :=
  propLogic2 _ _ Shared03.fact695 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact1838 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic18 _ _ fact1224 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1839 : Nonempty (sp79) := by
  have h3918 : Nonempty (sp79) := inferInstance
  exact h3918
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1840 : Nonempty (sp35) := by
  have h3919 : Nonempty (sp79) := condition1839
  let : Nonempty (sp79) := h3919
  have h3917 : Nonempty (sp35) := inferInstance
  exact h3917
private theorem fact1841 : ¬(T1Space (sp9)) :=
  have _h3920 : Nonempty (sp35) := condition1840
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1842 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3923 : Nonempty (sp35) := condition1840
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1843 : ¬(T2Space (sp9)) :=
  have _h3926 : Nonempty (sp35) := condition1840
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1844 : TopologyByExample.DSpace (sp9) :=
  propLogic16 _ _ fact1229 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1845 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic18 _ _ fact1230 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1846 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic18 _ _ fact1231 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1847 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic15 _ _ fact1232 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1848 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic46 _ _ _ fact1233 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1849 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic18 _ _ fact1234 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1850 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic18 _ _ fact1235 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1851 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic18 _ _ fact1236 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1852 : CompactSpace (sp9) :=
  propLogic16 _ _ fact1237 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1853 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic18 _ _ fact1238 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1854 : ¬(PrespectralSpace (sp9)) :=
  propLogic18 _ _ fact1239 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1855 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic16 _ _ fact1240 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1856 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic18 _ _ fact1241 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1857 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3955 : Nonempty (sp35) := condition1840
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1858 : ¬(Finite (sp9)) :=
  propLogic18 _ _ fact1243 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1859 : Countable (sp9) :=
  propLogic16 _ _ fact1244 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1860 : FirstCountableTopology (sp9) :=
  propLogic16 _ _ fact1245 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1861 : SecondCountableTopology (sp9) :=
  propLogic16 _ _ fact1246 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1862 : BaireSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1863 : T0Space (sp9) :=
  propLogic16 _ _ fact1248 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1864 : TopologyByExample.TDSpace (sp39) :=
  propLogic16 _ _ fact1249 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1865 : Nonempty (sp69) := by
  have h3973 : Nonempty (CofiniteTopology ℕ) := condition1554
  let : Nonempty (CofiniteTopology ℕ) := h3973
  have h3972 : Nonempty (sp69) := inferInstance
  exact h3972
private theorem fact1866 : ¬(T1Space (sp39)) :=
  have _h3974 : Nonempty (sp69) := condition1865
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1867 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3977 : Nonempty (sp69) := condition1865
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1868 : ¬(T2Space (sp39)) :=
  have _h3980 : Nonempty (sp69) := condition1865
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1869 : TopologyByExample.DSpace (sp39) :=
  propLogic16 _ _ fact1254 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1870 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic18 _ _ fact1255 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1871 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic18 _ _ fact1256 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1872 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic15 _ _ fact1257 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1873 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic46 _ _ _ fact1258 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1874 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic18 _ _ fact1259 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1875 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic18 _ _ fact1260 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1876 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic18 _ _ fact1261 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1877 : CompactSpace (sp39) :=
  propLogic16 _ _ fact1262 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1878 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic18 _ _ fact1263 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1879 : ¬(PrespectralSpace (sp39)) :=
  propLogic18 _ _ fact1264 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1880 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic16 _ _ fact1265 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1881 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic18 _ _ fact1266 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1882 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h4009 : Nonempty (sp69) := condition1865
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1883 : ¬(Finite (sp39)) :=
  propLogic18 _ _ fact1268 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1884 : Countable (sp39) :=
  propLogic16 _ _ fact1269 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1885 : FirstCountableTopology (sp39) :=
  propLogic16 _ _ fact1270 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1886 : SecondCountableTopology (sp39) :=
  propLogic16 _ _ fact1271 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1887 : BaireSpace (sp39) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1888 : T0Space (sp39) :=
  propLogic16 _ _ fact1273 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1889 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic44 _ _ _ fact1379 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1890 : ¬(T1Space (sp70)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1891 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1892 : ¬(T2Space (sp70)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1893 : TopologyByExample.DSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact573 fact1387 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1894 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact593 fact1386 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1895 : TopologyByExample.SoberSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact587 fact1385 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1896 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic44 _ _ _ fact1391 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1897 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic44 _ _ _ fact1393 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1898 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic44 _ _ _ fact1396 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1899 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic44 _ _ _ fact1395 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1900 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact571 fact1402 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1901 : ¬(CompactSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1902 : LocallyCompactSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact570 fact1401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1903 : PrespectralSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact568 fact1400 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1904 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact564 fact1408 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1905 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1906 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1907 : ¬(Finite (sp70)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1908 : Countable (PrimeSpectrum ℤ) := TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
private theorem fact1909 : Countable (sp70) :=
  propLogic55 _ _ _ Shared03.fact572 fact1908 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1910 : FirstCountableTopology (sp70) :=
  propLogic55 _ _ _ Shared03.fact575 fact1415 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1911 : SecondCountableTopology (sp70) :=
  propLogic55 _ _ _ Shared03.fact585 fact1414 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1912 : BaireSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact561 fact1418 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1913 : T0Space (sp70) :=
  propLogic55 _ _ _ Shared03.fact586 fact1384 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1914 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic50 _ _ _ fact1379 («conditional_rule.sum-t-d» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1915 : ¬(T1Space (sp66)) :=
  propLogic53 _ _ _ Shared02.fact415 («conditional_rule.sum-t1» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1916 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic53 _ _ _ Shared02.fact413 («conditional_rule.sum-kc-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1917 : ¬(T2Space (sp66)) :=
  propLogic53 _ _ _ Shared02.fact416 («conditional_rule.sum-t2» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1918 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic53 _ _ _ Shared02.fact145 («conditional_rule.sum-d-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1919 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic53 _ _ _ Shared02.fact171 («conditional_rule.sum-well-filtered» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1920 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic53 _ _ _ Shared02.fact172 («conditional_rule.sum-sober» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1921 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic50 _ _ _ fact1391 («conditional_rule.sum-alexandrov» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1922 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic53 _ _ _ Shared02.fact164 («conditional_rule.sum-scott» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1923 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic50 _ _ _ fact1396 («conditional_rule.sum-b-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1924 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic50 _ _ _ fact1395 («conditional_rule.sum-c-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1925 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic87 _ _ _ fact1402 Shared02.fact126 («conditional_rule.sum-core-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1926 : CompactSpace (sp66) :=
  propLogic87 _ _ _ fact1404 Shared02.fact118 («conditional_rule.sum-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1927 : LocallyCompactSpace (sp66) :=
  propLogic87 _ _ _ fact1401 Shared02.fact125 («conditional_rule.sum-locally-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1928 : PrespectralSpace (sp66) :=
  propLogic87 _ _ _ fact1400 Shared02.fact406 («conditional_rule.sum-compact-open-basis» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1929 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic87 _ _ _ fact1408 Shared02.fact111 («conditional_rule.sum-coherent» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1930 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic53 _ _ _ Shared02.fact161 («conditional_rule.sum-noetherian» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1931 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic53 _ _ _ Shared02.fact417 («conditional_rule.sum-zero-dimensional» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1932 : ¬(Finite (sp66)) :=
  propLogic53 _ _ _ Shared02.fact149 («conditional_rule.sum-finite» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1933 : Countable (sp66) :=
  propLogic87 _ _ _ fact1908 Shared02.fact139 («conditional_rule.sum-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1934 : FirstCountableTopology (sp66) :=
  propLogic87 _ _ _ fact1415 Shared02.fact412 («conditional_rule.sum-first-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1935 : SecondCountableTopology (sp66) :=
  propLogic87 _ _ _ fact1414 Shared02.fact138 («conditional_rule.sum-second-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1936 : BaireSpace (sp66) :=
  propLogic87 _ _ _ fact1418 Shared02.fact404 («conditional_rule.sum-baire» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1937 : T0Space (sp66) :=
  propLogic87 _ _ _ fact1384 Shared02.fact137 («conditional_rule.sum-t0» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1938 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic18 _ _ fact1889 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1939 : Nonempty TopologyByExample.KhalimskyLine := by
  have h4123 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h4123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1940 : Nonempty (sp70) := by
  have h4124 : Nonempty TopologyByExample.KhalimskyLine := condition1939
  let : Nonempty TopologyByExample.KhalimskyLine := h4124
  have h4122 : Nonempty (sp70) := inferInstance
  exact h4122
private theorem fact1941 : ¬(T1Space (sp45)) :=
  have _h4125 : Nonempty (sp70) := condition1940
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact1942 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h4128 : Nonempty (sp70) := condition1940
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact1943 : ¬(T2Space (sp45)) :=
  have _h4131 : Nonempty (sp70) := condition1940
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact1944 : TopologyByExample.DSpace (sp45) :=
  propLogic16 _ _ fact1893 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact1945 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic16 _ _ fact1894 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact1946 : TopologyByExample.SoberSpace (sp45) :=
  propLogic16 _ _ fact1895 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact1947 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic18 _ _ fact1896 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact1948 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic18 _ _ fact1897 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact1949 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic18 _ _ fact1898 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact1950 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic18 _ _ fact1899 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact1951 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic16 _ _ fact1900 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact1952 : CompactSpace (sp45) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact1953 : LocallyCompactSpace (sp45) :=
  propLogic16 _ _ fact1902 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact1954 : PrespectralSpace (sp45) :=
  propLogic16 _ _ fact1903 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact1955 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic16 _ _ fact1904 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact1956 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic18 _ _ fact1905 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact1957 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h4160 : Nonempty (sp70) := condition1940
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1958 : ¬(Finite (sp45)) :=
  propLogic18 _ _ fact1907 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact1959 : Countable (sp45) :=
  propLogic16 _ _ fact1909 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact1960 : FirstCountableTopology (sp45) :=
  propLogic16 _ _ fact1910 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact1961 : SecondCountableTopology (sp45) :=
  propLogic16 _ _ fact1911 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact1962 : BaireSpace (sp45) :=
  propLogic16 _ _ fact1912 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact1963 : T0Space (sp45) :=
  propLogic16 _ _ fact1913 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact1964 : ¬(R0Space (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_r0Space
private theorem fact1965 : ¬(T1Space (PrimeSpectrum ℤ)) :=
  propLogic3 _ _ fact1964 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1966 : ¬(Finite (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1393 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (PrimeSpectrum ℤ)))
private theorem fact1967 : ¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ)) :=
  propLogic20 _ _ _ fact1399 fact1966 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (PrimeSpectrum ℤ)))
private theorem fact1968 : ¬(NormalSpace (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_normalSpace
private theorem fact1969 : ¬(T2Space (PrimeSpectrum ℤ)) :=
  propLogic25 _ _ _ fact1404 fact1968 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1970 : LocallyPathConnectedSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
private theorem fact1971 : LocallyConnectedSpace (PrimeSpectrum ℤ) :=
  propLogic9 _ _ fact1970 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (PrimeSpectrum ℤ)))
private theorem fact1972 : ¬(PerfectlyNormalSpace (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1964 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1973 : ¬(ZeroDimensionalSpace (PrimeSpectrum ℤ)) :=
  propLogic25 _ _ _ fact1971 fact1972 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1974 : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ Shared03.fact1210 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1975 : TopologyByExample.CSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ fact1140 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1976 : TopologyByExample.AnticompactSpace TopologyByExample.Pseudocircle :=
  propLogic9 _ _ Shared03.fact1210 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1977 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ fact1976 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1978 : TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ Shared03.fact1210 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1979 : BaireSpace TopologyByExample.Pseudocircle :=
  propLogic9 _ _ Shared03.fact1216 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1980 : TopologyByExample.TDSpace (sp17) :=
  propLogic87 _ _ _ Shared02.fact591 Shared03.fact1218 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1981 : ¬(T1Space (sp17)) :=
  propLogic53 _ _ _ Shared03.fact1220 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1982 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact585 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1983 : ¬(T2Space (sp17)) :=
  propLogic50 _ _ _ Shared02.fact595 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1984 : TopologyByExample.DSpace (sp17) :=
  propLogic87 _ _ _ Shared02.fact577 Shared03.fact1215 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1985 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact597 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1986 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1987 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic50 _ _ _ Shared02.fact558 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1988 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact587 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1989 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact563 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1990 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact566 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1991 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic87 _ _ _ Shared02.fact572 Shared03.fact1209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1992 : ¬(CompactSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact570 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1993 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact565 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1994 : ¬(PrespectralSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact562 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1995 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact568 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1996 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact586 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1997 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic50 _ _ _ Shared02.fact602 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1998 : ¬(Finite (sp17)) :=
  propLogic50 _ _ _ Shared02.fact582 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1999 : Countable (sp17) :=
  propLogic87 _ _ _ Shared02.fact574 Shared03.fact1211 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2000 : ¬(FirstCountableTopology (sp17)) :=
  propLogic50 _ _ _ Shared02.fact557 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2001 : ¬(SecondCountableTopology (sp17)) :=
  propLogic50 _ _ _ Shared02.fact588 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2002 : BaireSpace (sp17) :=
  propLogic87 _ _ _ Shared02.fact564 fact1979 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2003 : T0Space (sp17) :=
  propLogic87 _ _ _ Shared02.fact593 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2004 : TopologyByExample.TDSpace (sp22) :=
  propLogic87 _ _ _ Shared03.fact466 Shared03.fact1218 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2005 : ¬(T1Space (sp22)) :=
  propLogic53 _ _ _ Shared03.fact1220 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2006 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact460 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2007 : ¬(T2Space (sp22)) :=
  propLogic50 _ _ _ Shared03.fact469 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2008 : TopologyByExample.DSpace (sp22) :=
  propLogic87 _ _ _ Shared03.fact455 Shared03.fact1215 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2009 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact471 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2010 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact465 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2011 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic50 _ _ _ Shared03.fact432 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2012 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2013 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact437 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2014 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact447 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2015 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic87 _ _ _ Shared03.fact452 Shared03.fact1209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2016 : CompactSpace (sp22) :=
  propLogic87 _ _ _ Shared03.fact450 fact1147 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2017 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact446 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2018 : ¬(PrespectralSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact436 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2019 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact449 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2020 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact461 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2021 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2022 : ¬(Finite (sp22)) :=
  propLogic50 _ _ _ Shared03.fact458 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2023 : Countable (sp22) :=
  propLogic87 _ _ _ Shared03.fact453 Shared03.fact1211 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2024 : ¬(FirstCountableTopology (sp22)) :=
  propLogic50 _ _ _ Shared03.fact431 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2025 : ¬(SecondCountableTopology (sp22)) :=
  propLogic50 _ _ _ Shared03.fact463 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2026 : ¬(BaireSpace (sp22)) :=
  propLogic50 _ _ _ Shared03.fact445 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2027 : T0Space (sp22) :=
  propLogic87 _ _ _ Shared03.fact468 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2028 : TopologyByExample.TDSpace (sp3) :=
  propLogic87 _ _ _ Shared00.fact654 Shared03.fact1218 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2029 : ¬(T1Space (sp3)) :=
  propLogic53 _ _ _ Shared03.fact1220 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2030 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2031 : ¬(T2Space (sp3)) :=
  propLogic50 _ _ _ Shared00.fact658 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2032 : TopologyByExample.DSpace (sp3) :=
  propLogic87 _ _ _ Shared00.fact640 Shared03.fact1215 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2033 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2034 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact653 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2035 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic50 _ _ _ Shared00.fact615 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2036 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact649 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2037 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact621 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2038 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact626 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2039 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic87 _ _ _ Shared00.fact633 Shared03.fact1209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2040 : CompactSpace (sp3) :=
  propLogic87 _ _ _ Shared00.fact630 fact1147 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2041 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact625 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2042 : ¬(PrespectralSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact620 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2043 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact629 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2044 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact648 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2045 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ Shared00.fact661 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2046 : ¬(Finite (sp3)) :=
  propLogic50 _ _ _ Shared00.fact644 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2047 : Countable (sp3) :=
  propLogic87 _ _ _ Shared00.fact636 Shared03.fact1211 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2048 : ¬(FirstCountableTopology (sp3)) :=
  propLogic50 _ _ _ Shared00.fact614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2049 : ¬(SecondCountableTopology (sp3)) :=
  propLogic50 _ _ _ Shared00.fact650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2050 : BaireSpace (sp3) :=
  propLogic87 _ _ _ Shared00.fact623 fact1979 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2051 : T0Space (sp3) :=
  propLogic87 _ _ _ Shared00.fact657 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2052 : TopologyByExample.TDSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1247 Shared03.fact860 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2053 : T1Space (sp63) :=
  propLogic87 _ _ _ Shared03.fact1234 Shared03.fact838 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2054 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic50 _ _ _ Shared03.fact1242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2055 : ¬(T2Space (sp63)) :=
  propLogic50 _ _ _ Shared03.fact1254 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2056 : TopologyByExample.DSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1235 Shared03.fact873 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2057 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic50 _ _ _ Shared03.fact1256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2058 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic50 _ _ _ Shared03.fact1245 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2059 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic50 _ _ _ Shared00.fact50 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2060 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic50 _ _ _ Shared00.fact84 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2061 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic50 _ _ _ Shared00.fact58 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2062 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic50 _ _ _ Shared00.fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2063 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic87 _ _ _ Shared00.fact69 Shared03.fact868 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2064 : ¬(CompactSpace (sp63)) :=
  propLogic53 _ _ _ Shared03.fact848 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2065 : LocallyCompactSpace (sp63) :=
  propLogic87 _ _ _ Shared00.fact81 Shared03.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2066 : ¬(PrespectralSpace (sp63)) :=
  propLogic53 _ _ _ Shared03.fact851 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2067 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic50 _ _ _ Shared03.fact1226 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2068 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic50 _ _ _ Shared00.fact82 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2069 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic50 _ _ _ Shared00.fact95 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2070 : ¬(Finite (sp63)) :=
  propLogic50 _ _ _ Shared00.fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2071 : ¬(Countable (sp63)) :=
  propLogic53 _ _ _ Shared03.fact871 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2072 : FirstCountableTopology (sp63) :=
  propLogic87 _ _ _ Shared03.fact1239 Shared03.fact878 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2073 : SecondCountableTopology (sp63) :=
  propLogic87 _ _ _ Shared00.fact85 Shared03.fact877 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2074 : BaireSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1221 Shared03.fact855 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2075 : T0Space (sp63) :=
  propLogic87 _ _ _ Shared03.fact1250 Shared03.fact889 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact2076 : TopologyByExample.TDSpace (sp50) :=
  propLogic87 _ _ _ Shared03.fact751 Shared03.fact1218 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2077 : ¬(T1Space (sp50)) :=
  propLogic53 _ _ _ Shared03.fact1220 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2078 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic50 _ _ _ Shared00.fact533 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2079 : ¬(T2Space (sp50)) :=
  propLogic50 _ _ _ Shared00.fact539 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2080 : TopologyByExample.DSpace (sp50) :=
  propLogic87 _ _ _ Shared03.fact737 Shared03.fact1215 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2081 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic50 _ _ _ Shared03.fact757 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2082 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic50 _ _ _ Shared03.fact749 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2083 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic50 _ _ _ Shared00.fact510 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2084 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic50 _ _ _ Shared00.fact535 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2085 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic50 _ _ _ Shared00.fact512 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2086 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic50 _ _ _ Shared00.fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2087 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic87 _ _ _ Shared03.fact736 Shared03.fact1209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2088 : ¬(CompactSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact491 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2089 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic50 _ _ _ Shared03.fact739 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2090 : ¬(PrespectralSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact486 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2091 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic50 _ _ _ Shared03.fact740 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2092 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic50 _ _ _ Shared00.fact534 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2093 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic50 _ _ _ Shared00.fact541 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2094 : ¬(Finite (sp50)) :=
  propLogic50 _ _ _ Shared02.fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2095 : Countable (sp50) :=
  propLogic87 _ _ _ Shared03.fact724 Shared03.fact1211 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2096 : FirstCountableTopology (sp50) :=
  propLogic87 _ _ _ Shared03.fact735 fact1167 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2097 : SecondCountableTopology (sp50) :=
  propLogic87 _ _ _ Shared03.fact734 fact1169 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2098 : ¬(BaireSpace (sp50)) :=
  propLogic50 _ _ _ Shared03.fact732 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact2099 : T0Space (sp50) :=
  propLogic87 _ _ _ Shared03.fact753 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.Pseudocircle)))
-- 10001000000000000001000: sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524305 : Nat).testBit i.val) :=
  Core.mk_realises 524305 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524305 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact23, realises134⟩
-- 10000000000000010001000: sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (557057 : Nat).testBit i.val) :=
  Core.mk_realises 557057 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557057 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact47, realises167⟩
-- 10001000000000010001000: sum(rationals, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (557073 : Nat).testBit i.val) :=
  Core.mk_realises 557073 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557073 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact71, realises169⟩
-- 11001000000000010001000: sum(rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (557075 : Nat).testBit i.val) :=
  Core.mk_realises 557075 (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557075 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact95, realises170⟩
-- 00000000101101000000100: sum(real-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  Core.mk_realises 1060096 (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact119, realises234⟩
-- 00000000101111000000100: open-extension(sum(real-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness242 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact120, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises242 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  Core.mk_realises 1064192 (dec_false fact120) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_true fact132) (dec_true fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact145, realises242⟩
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact155, fact156, fact158, fact160, fact162, fact164, fact166, fact168, fact170, fact172, fact173, fact174, fact175, fact177, fact178, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_true fact164) (dec_false fact166) (dec_false fact168) (dec_true fact170) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact177) (dec_false fact178) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact182, realises273⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact183, fact184, fact186, fact185, fact187, fact188, fact189, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact183) (dec_true fact184) (dec_true fact186) (dec_true fact185) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact208, realises322⟩
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact218, fact220, fact222, fact224, fact225, fact227, fact228, fact230, fact231, fact233, fact235, fact237, fact239, fact240, fact242, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact227) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_true fact240) (dec_true fact242) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact244, realises323⟩
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact268, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact269, fact270, fact271, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact283, fact285, fact287, fact289, fact291, fact293, fact294, fact295, fact297, fact299, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact283) (dec_false fact285) (dec_false fact287) (dec_false fact289) (dec_false fact291) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact297) (dec_true fact299) (dec_true fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact304, realises325⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_true fact326) (dec_false fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact328, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_true fact350) (dec_false fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact352, realises327⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact376, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact377, fact378, fact379, fact380, fact273, fact381, fact382, fact383, fact384, fact385, fact386, fact282, fact284, fact286, fact288, fact290, fact292, fact387, fact388, fact296, fact298, fact300, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_true fact273) (dec_true fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact282) (dec_false fact284) (dec_false fact286) (dec_false fact288) (dec_false fact290) (dec_false fact292) (dec_false fact387) (dec_false fact388) (dec_false fact296) (dec_true fact298) (dec_true fact300) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact303, realises330⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact390, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact390) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_true fact412) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact414, realises332⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact415, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact415) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact439, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact440, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact440) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_true fact463) (dec_false fact464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact465, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact467, fact469, fact470, fact471, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact481, fact483, fact485, fact487, fact489, fact491, fact492, fact493, fact495, fact497, fact499, fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact467) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact481) (dec_true fact483) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact495) (dec_true fact497) (dec_true fact499) (dec_false fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact502, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact503, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact503) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true fact508) (dec_true fact509) (dec_true fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_true fact525) (dec_false fact526)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact527, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact466, fact468, fact528, fact529, fact472, fact530, fact531, fact532, fact533, fact534, fact535, fact480, fact482, fact484, fact486, fact488, fact490, fact536, fact537, fact494, fact496, fact498, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact466) (dec_false fact468) (dec_false fact528) (dec_false fact529) (dec_true fact472) (dec_true fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact480) (dec_true fact482) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_false fact536) (dec_false fact537) (dec_false fact494) (dec_true fact496) (dec_true fact498) (dec_false fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact501, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact1335, Shared02.fact1338, Shared02.fact1331, Shared02.fact1339, Shared02.fact1329, Shared02.fact1340, Shared02.fact1333, fact217, fact219, fact221, fact223, Shared02.fact1323, fact226, Shared02.fact1332, fact229, Shared02.fact1319, fact232, fact234, fact236, fact238, Shared02.fact1330, fact241, Shared02.fact1318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared02.fact1335) (dec_false Shared02.fact1338) (dec_false Shared02.fact1331) (dec_false Shared02.fact1339) (dec_false Shared02.fact1329) (dec_false Shared02.fact1340) (dec_false Shared02.fact1333) (dec_false fact217) (dec_false fact219) (dec_false fact221) (dec_false fact223) (dec_true Shared02.fact1323) (dec_false fact226) (dec_true Shared02.fact1332) (dec_false fact229) (dec_false Shared02.fact1319) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_true Shared02.fact1330) (dec_true fact241) (dec_false Shared02.fact1318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact1336, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_true fact547) (dec_false fact548) (dec_true fact549) (dec_true fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_false fact561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact562, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact563, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact563) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_true fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_true fact585) (dec_false fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact587, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact588, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact588) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_true fact599) (dec_true fact600) (dec_true fact601) (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_true fact609) (dec_true fact610) (dec_false fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact612, realises354⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_true fact634) (dec_false fact635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact636, realises371⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact637, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact637) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact661, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared03.fact1761, Shared02.fact1337, Shared01.fact1292, Shared01.fact1297, Shared03.fact811, Shared03.fact1474, Shared03.fact1469, Shared03.fact1729, Shared03.fact818, Shared03.fact1732, Shared03.fact801, Shared03.fact803, Shared03.fact1738, Shared03.fact802, Shared03.fact1731, Shared03.fact1454, Shared01.fact1294, Shared01.fact1298, Shared01.fact1291, Shared03.fact1728, Shared03.fact1461, Shared03.fact1460, Shared03.fact1468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared03.fact1761) (dec_false Shared02.fact1337) (dec_false Shared01.fact1292) (dec_false Shared01.fact1297) (dec_false Shared03.fact811) (dec_false Shared03.fact1474) (dec_false Shared03.fact1469) (dec_false Shared03.fact1729) (dec_true Shared03.fact818) (dec_false Shared03.fact1732) (dec_true Shared03.fact801) (dec_true Shared03.fact803) (dec_false Shared03.fact1738) (dec_true Shared03.fact802) (dec_false Shared03.fact1731) (dec_true Shared03.fact1454) (dec_false Shared01.fact1294) (dec_false Shared01.fact1298) (dec_false Shared01.fact1291) (dec_false Shared03.fact1728) (dec_true Shared03.fact1461) (dec_true Shared03.fact1460) (dec_false Shared03.fact1468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact831, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_false fact671) (dec_true fact672) (dec_true fact673) (dec_true fact674) (dec_true fact675) (dec_false fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_true fact683) (dec_false fact684)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact685, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact686, fact687, fact689, fact690, fact691, fact692, fact693, fact699, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact712, fact713, fact714, fact716, fact717, fact718, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact686) (dec_true fact687) (dec_true fact689) (dec_true fact690) (dec_true fact691) (dec_true fact692) (dec_true fact693) (dec_false fact699) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_false fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact723, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact747, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact748, fact749, fact750, fact751, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact762, fact764, fact766, fact768, fact770, fact772, fact773, fact774, fact776, fact778, fact780, fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact762) (dec_false fact764) (dec_false fact766) (dec_false fact768) (dec_false fact770) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact776) (dec_true fact778) (dec_true fact780) (dec_false fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact783, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_true fact804) (dec_true fact805) (dec_false fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact807, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_true fact828) (dec_true fact829) (dec_false fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact831, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact832, fact833, fact834, fact835, fact752, fact836, fact837, fact838, fact839, fact840, fact841, fact761, fact763, fact765, fact767, fact769, fact771, fact842, fact843, fact775, fact777, fact779, fact844⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact752) (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact761) (dec_false fact763) (dec_false fact765) (dec_false fact767) (dec_false fact769) (dec_false fact771) (dec_false fact842) (dec_false fact843) (dec_true fact775) (dec_true fact777) (dec_true fact779) (dec_false fact844)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact782, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact845, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact845) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_false fact868)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact869, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact879, fact881, fact883, fact885, fact887, fact889, fact891, fact893, fact895, fact897, fact898, fact899, fact901, fact903, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact879) (dec_false fact881) (dec_false fact883) (dec_false fact885) (dec_false fact887) (dec_true fact889) (dec_false fact891) (dec_false fact893) (dec_false fact895) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact901) (dec_true fact903) (dec_true fact905) (dec_false fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact908, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact909, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact909) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_true fact931) (dec_true fact932) (dec_false fact933)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact934, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact935, fact937, fact938, fact939, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact935) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_true fact957) (dec_true fact958) (dec_false fact959)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact960, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact961, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact961) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_true fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981) (dec_true fact982) (dec_true fact983) (dec_false fact984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact985, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact870, fact936, fact986, fact987, fact940, fact988, fact989, fact878, fact880, fact882, fact884, fact886, fact888, fact890, fact892, fact894, fact896, fact990, fact991, fact900, fact902, fact904, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact870) (dec_false fact936) (dec_false fact986) (dec_false fact987) (dec_true fact940) (dec_true fact988) (dec_true fact989) (dec_false fact878) (dec_false fact880) (dec_false fact882) (dec_false fact884) (dec_false fact886) (dec_true fact888) (dec_false fact890) (dec_false fact892) (dec_false fact894) (dec_false fact896) (dec_false fact990) (dec_false fact991) (dec_true fact900) (dec_true fact902) (dec_true fact904) (dec_false fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact907, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_true fact1013) (dec_true fact1014) (dec_false fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact1016, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_true fact1037) (dec_true fact1038) (dec_false fact1039)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1040, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060) (dec_true fact1061) (dec_true fact1062) (dec_false fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1064, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_true fact1085) (dec_true fact1086) (dec_false fact1087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact1088, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1112, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_true fact1118) (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_true fact1133) (dec_true fact1134) (dec_false fact1135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1136, realises459⟩
-- 10001110000000010001110: product(pseudocircle, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness460 : (TopologyByExample.TDSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (Countable ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) := ⟨fact1137, fact1139, fact1146, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1168, fact1170, fact1171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises460 : Core.studyRow ((TopologyByExample.Pseudocircle) × (ℚ)) = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  Core.mk_realises 3702897 (dec_true fact1137) (dec_false fact1139) (dec_false fact1146) (dec_false fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1168) (dec_true fact1170) (dec_false fact1171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow460 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Pseudocircle) × (ℚ)), inferInstance, fact1172, realises460⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact1173, fact1174, fact1175, fact1176, fact1178, fact1180, fact1182, fact1183, fact1186, fact1188, fact1190, fact1192, fact1194, fact1196, fact1198, fact1200, fact1202, fact1203, fact1204, fact1207, fact1209, fact1212, fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1178) (dec_false fact1180) (dec_false fact1182) (dec_false fact1183) (dec_false fact1186) (dec_false fact1188) (dec_false fact1190) (dec_false fact1192) (dec_true fact1194) (dec_false fact1196) (dec_false fact1198) (dec_true fact1200) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1207) (dec_true fact1209) (dec_true fact1212) (dec_false fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1216, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1217, fact1218, fact1219, fact1220, fact1177, fact1179, fact1181, fact1221, fact1185, fact1187, fact1189, fact1191, fact1193, fact1195, fact1197, fact1199, fact1201, fact1222, fact1223, fact1206, fact1208, fact1211, fact1213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1177) (dec_false fact1179) (dec_false fact1181) (dec_false fact1221) (dec_false fact1185) (dec_false fact1187) (dec_false fact1189) (dec_false fact1191) (dec_true fact1193) (dec_false fact1195) (dec_false fact1197) (dec_true fact1199) (dec_false fact1201) (dec_false fact1222) (dec_false fact1223) (dec_true fact1206) (dec_true fact1208) (dec_true fact1211) (dec_false fact1213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1215, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1224, fact1225, fact1226, fact1227, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_true fact1245) (dec_true fact1246) (dec_false fact1247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1248, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1249, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact1249) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_true fact1270) (dec_true fact1271) (dec_false fact1272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1273, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1274, fact1275, fact1276, fact1277, fact1278, fact1280, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_true fact1280) (dec_true fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297) (dec_false fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1299, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact146, fact1250, fact1300, fact1301, fact1228, fact1279, fact1281, fact154, fact1184, fact157, fact159, fact161, fact163, fact165, fact167, fact169, fact171, fact1302, fact1303, fact1205, fact176, fact1210, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact146) (dec_false fact1250) (dec_false fact1300) (dec_false fact1301) (dec_true fact1228) (dec_true fact1279) (dec_true fact1281) (dec_false fact154) (dec_false fact1184) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_true fact163) (dec_false fact165) (dec_false fact167) (dec_true fact169) (dec_false fact171) (dec_false fact1302) (dec_false fact1303) (dec_true fact1205) (dec_true fact176) (dec_true fact1210) (dec_false fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact181, realises467⟩
-- 11111110000000010101110: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness498 : (TopologyByExample.TDSpace ℚ) ∧ (T1Space ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (T2Space ℚ) ∧ (TopologyByExample.DSpace ℚ) ∧ (TopologyByExample.WellFilteredSpace ℚ) ∧ (TopologyByExample.SoberSpace ℚ) ∧ (¬(AlexandrovDiscrete ℚ)) ∧ (¬(TopologyByExample.ScottTopologySpace ℚ)) ∧ (¬(TopologyByExample.BSpace ℚ)) ∧ (¬(TopologyByExample.CSpace ℚ)) ∧ (¬(TopologyByExample.CoreCompactSpace ℚ)) ∧ (¬(CompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (¬(PrespectralSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (¬(TopologicalSpace.NoetherianSpace ℚ)) ∧ (ZeroDimensionalSpace ℚ) ∧ (¬(Finite ℚ)) ∧ (Countable ℚ) ∧ (FirstCountableTopology ℚ) ∧ (SecondCountableTopology ℚ) ∧ (¬(BaireSpace ℚ)) := ⟨Shared02.fact1390, Shared03.fact675, Shared02.fact446, Shared03.fact669, Shared02.fact1383, Shared02.fact1398, Shared03.fact677, Shared01.fact1261, Shared01.fact1274, Shared01.fact1263, Shared01.fact1262, Shared03.fact678, Shared03.fact688, Shared03.fact659, Shared02.fact436, Shared01.fact1268, Shared03.fact689, Shared01.fact1278, Shared03.fact684, Shared03.fact666, Shared03.fact686, Shared02.fact45, Shared03.fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises498 : Core.studyRow (ℚ) = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  Core.mk_realises 3833983 (dec_true Shared02.fact1390) (dec_true Shared03.fact675) (dec_true Shared02.fact446) (dec_true Shared03.fact669) (dec_true Shared02.fact1383) (dec_true Shared02.fact1398) (dec_true Shared03.fact677) (dec_false Shared01.fact1261) (dec_false Shared01.fact1274) (dec_false Shared01.fact1263) (dec_false Shared01.fact1262) (dec_false Shared03.fact678) (dec_false Shared03.fact688) (dec_false Shared03.fact659) (dec_false Shared02.fact436) (dec_true Shared01.fact1268) (dec_false Shared03.fact689) (dec_true Shared01.fact1278) (dec_false Shared03.fact684) (dec_true Shared03.fact666) (dec_true Shared03.fact686) (dec_true Shared02.fact45) (dec_false Shared03.fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow498 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared03.fact695, realises498⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1304, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact1304) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1328, realises676⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1329, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1329) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1353, realises704⟩
-- 10001000000000010001001: closed-extension(sum(rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness706 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1354, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises706 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  Core.mk_realises 4751377 (dec_true fact1354) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow706 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1378, realises706⟩
-- 00001110000111110000101: sum(either-or, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness867 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1380, fact1381, fact1382, fact1383, fact1388, fact1389, fact1390, fact1392, fact1394, fact1397, fact1398, fact1403, fact1405, fact1406, fact1407, fact1409, fact1410, fact1411, fact1412, fact1413, fact1416, fact1417, fact1419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises867 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  Core.mk_realises 5306480 (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390) (dec_false fact1392) (dec_false fact1394) (dec_false fact1397) (dec_false fact1398) (dec_true fact1403) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_true fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1416) (dec_false fact1417) (dec_true fact1419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow867 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1420, realises867⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1444, realises888⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1468, realises890⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1469, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1469) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1493, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1494, fact1496, fact1498, fact1502, fact1495, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1497, fact1513, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1494) (dec_false fact1496) (dec_false fact1498) (dec_false fact1502) (dec_false fact1495) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1497) (dec_false fact1513) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1523, realises896⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1524, fact1525, fact1527, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1526, fact1543, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1524) (dec_false fact1525) (dec_false fact1527) (dec_false fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1526) (dec_false fact1543) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1552, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1553, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1553) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1578, realises899⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_false fact1591) (dec_true fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1602, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1603, fact1605, fact1607, fact1611, fact1604, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1606, fact1622, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1603) (dec_false fact1605) (dec_false fact1607) (dec_false fact1611) (dec_false fact1604) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_false fact1621) (dec_false fact1606) (dec_false fact1622) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1631, realises915⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1655, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1656, fact1658, fact1660, fact1664, fact1657, fact1659, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1656) (dec_false fact1658) (dec_false fact1660) (dec_false fact1664) (dec_false fact1657) (dec_false fact1659) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_true fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_false fact1675) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1685, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1709, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1710, fact1711, fact1713, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1712, fact1729, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1710) (dec_false fact1711) (dec_false fact1713) (dec_false fact1717) (dec_true fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1712) (dec_false fact1729) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_true fact1735) (dec_true fact1736) (dec_true fact1737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1738, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1739, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1739) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_true fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_true fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_true fact1759) (dec_true fact1760) (dec_true fact1761) (dec_true fact1762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1763, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1764, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1764) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_true fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_true fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_true fact1784) (dec_true fact1785) (dec_true fact1786) (dec_true fact1787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1788, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1789, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1789) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_true fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_true fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_true fact1809) (dec_true fact1810) (dec_true fact1811) (dec_true fact1812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1813, realises1061⟩
-- 10001110000000010001111: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1063 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) ∧ (Countable (TopologyByExample.ClosedExtension (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℚ))) := ⟨fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1063 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  Core.mk_realises 7897201 (dec_true fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_true fact1818) (dec_true fact1819) (dec_true fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_true fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_true fact1833) (dec_true fact1834) (dec_true fact1835) (dec_true fact1836)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1063 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact1837, realises1063⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1838, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1838) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_true fact1844) (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_true fact1852) (dec_false fact1853) (dec_false fact1854) (dec_true fact1855) (dec_false fact1856) (dec_false fact1857) (dec_false fact1858) (dec_true fact1859) (dec_true fact1860) (dec_true fact1861) (dec_true fact1862)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1863, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1864, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1864) (dec_false fact1866) (dec_false fact1867) (dec_false fact1868) (dec_true fact1869) (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_true fact1877) (dec_false fact1878) (dec_false fact1879) (dec_true fact1880) (dec_false fact1881) (dec_false fact1882) (dec_false fact1883) (dec_true fact1884) (dec_true fact1885) (dec_true fact1886) (dec_true fact1887)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1888, realises1068⟩
-- 00001110000101110001111: sum(khalimsky-line, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1075 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1909, fact1910, fact1911, fact1912⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1075 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  Core.mk_realises 7923824 (dec_false fact1889) (dec_false fact1890) (dec_false fact1891) (dec_false fact1892) (dec_true fact1893) (dec_true fact1894) (dec_true fact1895) (dec_false fact1896) (dec_false fact1897) (dec_false fact1898) (dec_false fact1899) (dec_true fact1900) (dec_false fact1901) (dec_true fact1902) (dec_true fact1903) (dec_true fact1904) (dec_false fact1905) (dec_false fact1906) (dec_false fact1907) (dec_true fact1909) (dec_true fact1910) (dec_true fact1911) (dec_true fact1912)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1075 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1913, realises1075⟩
-- 00000000000111110001111: sum(prime-ideal-topology, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1085 : (¬(TopologyByExample.TDSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933, fact1934, fact1935, fact1936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1085 : Core.studyRow ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  Core.mk_realises 7927808 (dec_false fact1914) (dec_false fact1915) (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_false fact1919) (dec_false fact1920) (dec_false fact1921) (dec_false fact1922) (dec_false fact1923) (dec_false fact1924) (dec_true fact1925) (dec_true fact1926) (dec_true fact1927) (dec_true fact1928) (dec_true fact1929) (dec_false fact1930) (dec_false fact1931) (dec_false fact1932) (dec_true fact1933) (dec_true fact1934) (dec_true fact1935) (dec_true fact1936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1085 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  ⟨((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1937, realises1085⟩
-- 00001110000111110001111: open-extension(sum(khalimsky-line, prime-ideal-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1089 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) := ⟨fact1938, fact1941, fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956, fact1957, fact1958, fact1959, fact1960, fact1961, fact1962⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1089 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  Core.mk_realises 7927920 (dec_false fact1938) (dec_false fact1941) (dec_false fact1942) (dec_false fact1943) (dec_true fact1944) (dec_true fact1945) (dec_true fact1946) (dec_false fact1947) (dec_false fact1948) (dec_false fact1949) (dec_false fact1950) (dec_true fact1951) (dec_true fact1952) (dec_true fact1953) (dec_true fact1954) (dec_true fact1955) (dec_false fact1956) (dec_false fact1957) (dec_false fact1958) (dec_true fact1959) (dec_true fact1960) (dec_true fact1961) (dec_true fact1962)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1089 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))), inferInstance, fact1963, realises1089⟩
-- 00001110000111111001111: prime-ideal-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1103 : (¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ))) ∧ (¬(T1Space (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ))) ∧ (¬(T2Space (PrimeSpectrum ℤ))) ∧ (TopologyByExample.DSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.SoberSpace (PrimeSpectrum ℤ)) ∧ (¬(AlexandrovDiscrete (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.BSpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.CSpace (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ)) ∧ (CompactSpace (PrimeSpectrum ℤ)) ∧ (LocallyCompactSpace (PrimeSpectrum ℤ)) ∧ (PrespectralSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.CoherentSpace (PrimeSpectrum ℤ)) ∧ (TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ)) ∧ (¬(ZeroDimensionalSpace (PrimeSpectrum ℤ))) ∧ (¬(Finite (PrimeSpectrum ℤ))) ∧ (Countable (PrimeSpectrum ℤ)) ∧ (FirstCountableTopology (PrimeSpectrum ℤ)) ∧ (SecondCountableTopology (PrimeSpectrum ℤ)) ∧ (BaireSpace (PrimeSpectrum ℤ)) := ⟨fact1379, fact1965, fact1967, fact1969, fact1387, fact1386, fact1385, fact1391, fact1393, fact1396, fact1395, fact1402, fact1404, fact1401, fact1400, fact1408, fact1399, fact1973, fact1966, fact1908, fact1415, fact1414, fact1418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1103 : Core.studyRow (PrimeSpectrum ℤ) = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  Core.mk_realises 7993456 (dec_false fact1379) (dec_false fact1965) (dec_false fact1967) (dec_false fact1969) (dec_true fact1387) (dec_true fact1386) (dec_true fact1385) (dec_false fact1391) (dec_false fact1393) (dec_false fact1396) (dec_false fact1395) (dec_true fact1402) (dec_true fact1404) (dec_true fact1401) (dec_true fact1400) (dec_true fact1408) (dec_true fact1399) (dec_false fact1973) (dec_false fact1966) (dec_true fact1908) (dec_true fact1415) (dec_true fact1414) (dec_true fact1418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  ⟨(PrimeSpectrum ℤ), inferInstance, fact1384, realises1103⟩
-- 10001111111111111011111: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1115 : (TopologyByExample.TDSpace TopologyByExample.Pseudocircle) ∧ (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.DSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.SoberSpace TopologyByExample.Pseudocircle) ∧ (AlexandrovDiscrete TopologyByExample.Pseudocircle) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.BSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (PrespectralSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle)) ∧ (Finite TopologyByExample.Pseudocircle) ∧ (Countable TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (SecondCountableTopology TopologyByExample.Pseudocircle) ∧ (BaireSpace TopologyByExample.Pseudocircle) := ⟨Shared03.fact1218, Shared03.fact1220, fact1145, fact1149, Shared03.fact1215, Shared03.fact1214, Shared03.fact1213, Shared03.fact1205, fact1974, fact1140, fact1975, Shared03.fact1209, fact1147, Shared03.fact1208, fact1141, fact1977, fact1978, fact1144, Shared03.fact1210, Shared03.fact1211, fact1167, fact1169, fact1979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1115 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  Core.mk_realises 8257521 (dec_true Shared03.fact1218) (dec_false Shared03.fact1220) (dec_false fact1145) (dec_false fact1149) (dec_true Shared03.fact1215) (dec_true Shared03.fact1214) (dec_true Shared03.fact1213) (dec_true Shared03.fact1205) (dec_true fact1974) (dec_true fact1140) (dec_true fact1975) (dec_true Shared03.fact1209) (dec_true fact1147) (dec_true Shared03.fact1208) (dec_true fact1141) (dec_true fact1977) (dec_true fact1978) (dec_false fact1144) (dec_true Shared03.fact1210) (dec_true Shared03.fact1211) (dec_true fact1167) (dec_true fact1169) (dec_true fact1979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Pseudocircle), inferInstance, Shared03.fact1212, realises1115⟩
-- 10001000000100000001001: sum(duplicate-countable-branch-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1202 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) := ⟨fact1980, fact1981, fact1982, fact1983, fact1984, fact1985, fact1986, fact1987, fact1988, fact1989, fact1990, fact1991, fact1992, fact1993, fact1994, fact1995, fact1996, fact1997, fact1998, fact1999, fact2000, fact2001, fact2002⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1202 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (4720657 : Nat).testBit i.val) :=
  Core.mk_realises 4720657 (dec_true fact1980) (dec_false fact1981) (dec_false fact1982) (dec_false fact1983) (dec_true fact1984) (dec_false fact1985) (dec_false fact1986) (dec_false fact1987) (dec_false fact1988) (dec_false fact1989) (dec_false fact1990) (dec_true fact1991) (dec_false fact1992) (dec_false fact1993) (dec_false fact1994) (dec_false fact1995) (dec_false fact1996) (dec_false fact1997) (dec_false fact1998) (dec_true fact1999) (dec_false fact2000) (dec_false fact2001) (dec_true fact2002)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact2003, realises1202⟩
-- 10001000000110000001000: sum(cofinite-point-countable-branch-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1224 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) := ⟨fact2004, fact2005, fact2006, fact2007, fact2008, fact2009, fact2010, fact2011, fact2012, fact2013, fact2014, fact2015, fact2016, fact2017, fact2018, fact2019, fact2020, fact2021, fact2022, fact2023, fact2024, fact2025, fact2026⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1224 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (530449 : Nat).testBit i.val) :=
  Core.mk_realises 530449 (dec_true fact2004) (dec_false fact2005) (dec_false fact2006) (dec_false fact2007) (dec_true fact2008) (dec_false fact2009) (dec_false fact2010) (dec_false fact2011) (dec_false fact2012) (dec_false fact2013) (dec_false fact2014) (dec_true fact2015) (dec_true fact2016) (dec_false fact2017) (dec_false fact2018) (dec_false fact2019) (dec_false fact2020) (dec_false fact2021) (dec_false fact2022) (dec_true fact2023) (dec_false fact2024) (dec_false fact2025) (dec_false fact2026)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530449 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact2027, realises1224⟩
-- 10001000000110000001001: sum(cofinite-point-duplicate-countable-branch-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1225 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle))) := ⟨fact2028, fact2029, fact2030, fact2031, fact2032, fact2033, fact2034, fact2035, fact2036, fact2037, fact2038, fact2039, fact2040, fact2041, fact2042, fact2043, fact2044, fact2045, fact2046, fact2047, fact2048, fact2049, fact2050⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1225 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (4724753 : Nat).testBit i.val) :=
  Core.mk_realises 4724753 (dec_true fact2028) (dec_false fact2029) (dec_false fact2030) (dec_false fact2031) (dec_true fact2032) (dec_false fact2033) (dec_false fact2034) (dec_false fact2035) (dec_false fact2036) (dec_false fact2037) (dec_false fact2038) (dec_true fact2039) (dec_true fact2040) (dec_false fact2041) (dec_false fact2042) (dec_false fact2043) (dec_false fact2044) (dec_false fact2045) (dec_false fact2046) (dec_true fact2047) (dec_false fact2048) (dec_false fact2049) (dec_true fact2050)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724753 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact2051, realises1225⟩
-- 11001000000101000000111: sum(alexandroff-duplicate(cofinite-naturals), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1239 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) := ⟨fact2052, fact2053, fact2054, fact2055, fact2056, fact2057, fact2058, fact2059, fact2060, fact2061, fact2062, fact2063, fact2064, fact2065, fact2066, fact2067, fact2068, fact2069, fact2070, fact2071, fact2072, fact2073, fact2074⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1239 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)) = (fun i ↦ (7350291 : Nat).testBit i.val) :=
  Core.mk_realises 7350291 (dec_true fact2052) (dec_true fact2053) (dec_false fact2054) (dec_false fact2055) (dec_true fact2056) (dec_false fact2057) (dec_false fact2058) (dec_false fact2059) (dec_false fact2060) (dec_false fact2061) (dec_false fact2062) (dec_true fact2063) (dec_false fact2064) (dec_true fact2065) (dec_false fact2066) (dec_false fact2067) (dec_false fact2068) (dec_false fact2069) (dec_false fact2070) (dec_false fact2071) (dec_true fact2072) (dec_true fact2073) (dec_true fact2074)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350291 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)), inferInstance, fact2075, realises1239⟩
-- 10001000000100000001110: sum(coded-cylinder-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1304 : (TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)))) := ⟨fact2076, fact2077, fact2078, fact2079, fact2080, fact2081, fact2082, fact2083, fact2084, fact2085, fact2086, fact2087, fact2088, fact2089, fact2090, fact2091, fact2092, fact2093, fact2094, fact2095, fact2096, fact2097, fact2098⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1304 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (3672081 : Nat).testBit i.val) :=
  Core.mk_realises 3672081 (dec_true fact2076) (dec_false fact2077) (dec_false fact2078) (dec_false fact2079) (dec_true fact2080) (dec_false fact2081) (dec_false fact2082) (dec_false fact2083) (dec_false fact2084) (dec_false fact2085) (dec_false fact2086) (dec_true fact2087) (dec_false fact2088) (dec_false fact2089) (dec_false fact2090) (dec_false fact2091) (dec_false fact2092) (dec_false fact2093) (dec_false fact2094) (dec_true fact2095) (dec_true fact2096) (dec_true fact2097) (dec_false fact2098)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact2099, realises1304⟩
-- 11001110000010000001110: cofinite-point(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1361 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (ℚ))) ∧ (T1Space (TopologyByExample.CofinitePoint (ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (CompactSpace (TopologyByExample.CofinitePoint (ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (ℚ)))) ∧ (¬(Finite (TopologyByExample.CofinitePoint (ℚ)))) ∧ (Countable (TopologyByExample.CofinitePoint (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.CofinitePoint (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.CofinitePoint (ℚ))) ∧ (¬(BaireSpace (TopologyByExample.CofinitePoint (ℚ)))) := ⟨Shared02.fact469, Shared02.fact458, Shared02.fact464, Shared02.fact472, Shared02.fact459, Shared02.fact474, Shared02.fact468, Shared02.fact435, Shared02.fact466, Shared02.fact438, Shared02.fact445, Shared02.fact456, Shared02.fact453, Shared02.fact434, Shared02.fact437, Shared02.fact452, Shared02.fact465, Shared02.fact475, Shared02.fact462, Shared02.fact457, Shared02.fact463, Shared02.fact467, Shared02.fact444⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1361 : Core.studyRow (TopologyByExample.CofinitePoint (ℚ)) = (fun i ↦ (3674227 : Nat).testBit i.val) :=
  Core.mk_realises 3674227 (dec_true Shared02.fact469) (dec_true Shared02.fact458) (dec_false Shared02.fact464) (dec_false Shared02.fact472) (dec_true Shared02.fact459) (dec_true Shared02.fact474) (dec_true Shared02.fact468) (dec_false Shared02.fact435) (dec_false Shared02.fact466) (dec_false Shared02.fact438) (dec_false Shared02.fact445) (dec_false Shared02.fact456) (dec_true Shared02.fact453) (dec_false Shared02.fact434) (dec_false Shared02.fact437) (dec_false Shared02.fact452) (dec_false Shared02.fact465) (dec_false Shared02.fact475) (dec_false Shared02.fact462) (dec_true Shared02.fact457) (dec_true Shared02.fact463) (dec_true Shared02.fact467) (dec_false Shared02.fact444)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1361 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674227 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint (ℚ)), inferInstance, Shared02.fact471, realises1361⟩
-- 11001110000010000001111: cofinite-point(alexandroff-duplicate(rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1364 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) := ⟨Shared01.fact408, Shared01.fact399, Shared01.fact403, Shared01.fact410, Shared01.fact400, Shared01.fact412, Shared01.fact407, Shared01.fact390, Shared01.fact405, Shared01.fact392, Shared01.fact394, Shared01.fact397, Shared01.fact396, Shared01.fact389, Shared01.fact391, Shared01.fact395, Shared01.fact404, Shared01.fact413, Shared01.fact401, Shared01.fact398, Shared01.fact402, Shared01.fact406, Shared01.fact393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1364 : Core.studyRow (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) = (fun i ↦ (7868531 : Nat).testBit i.val) :=
  Core.mk_realises 7868531 (dec_true Shared01.fact408) (dec_true Shared01.fact399) (dec_false Shared01.fact403) (dec_false Shared01.fact410) (dec_true Shared01.fact400) (dec_true Shared01.fact412) (dec_true Shared01.fact407) (dec_false Shared01.fact390) (dec_false Shared01.fact405) (dec_false Shared01.fact392) (dec_false Shared01.fact394) (dec_false Shared01.fact397) (dec_true Shared01.fact396) (dec_false Shared01.fact389) (dec_false Shared01.fact391) (dec_false Shared01.fact395) (dec_false Shared01.fact404) (dec_false Shared01.fact413) (dec_false Shared01.fact401) (dec_true Shared01.fact398) (dec_true Shared01.fact402) (dec_true Shared01.fact406) (dec_true Shared01.fact393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1364 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868531 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))), inferInstance, Shared01.fact409, realises1364⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
