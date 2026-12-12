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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofinitePointExamples
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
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
public import TopologyByExample.Theorems.LinesWithOrigins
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp2 := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp3 := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp4 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp5 := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp6 := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))
private noncomputable abbrev sp7 := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp8 := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp9 := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp10 := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp11 := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp12 := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp13 := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp14 := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp15 := ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp18 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp19 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp20 := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp21 := ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp22 := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp23 := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp24 := (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp25 := ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp26 := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp27 := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp31 := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp32 := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp33 := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp34 := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp35 := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp36 := TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp37 := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp39 := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp42 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)
private noncomputable abbrev sp46 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp47 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp48 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp49 := (TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp50 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp52 := (TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp53 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))
private noncomputable abbrev sp55 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp56 := TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point
private noncomputable abbrev sp57 := TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point
private noncomputable abbrev sp58 := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)
private noncomputable abbrev sp59 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp60 := (CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp62 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp63 := (CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp66 := TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp68 := TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp70 := (CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp71 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)
private noncomputable abbrev sp72 := TopologyByExample.ClosedExtension (CofiniteTopology ℕ)
private noncomputable abbrev sp73 := TopologyByExample.OpenExtension (CofiniteTopology ℝ)
private noncomputable abbrev sp74 := (CofiniteTopology ℕ) × (CofiniteTopology ℝ)
private noncomputable abbrev sp75 := (ℝ × ℝ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact781 Shared03.fact1004 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact1 : ¬(T1Space (sp46)) :=
  propLogic29 _ _ _ Shared03.fact1008 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact997 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact3 : ¬(T2Space (sp46)) :=
  propLogic29 _ _ _ Shared03.fact1010 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact991 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact1011 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact1003 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic29 _ _ _ Shared03.fact965 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact1001 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact972 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact975 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact766 Shared03.fact986 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact12 : CompactSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1244 Shared03.fact980 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact13 : LocallyCompactSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact765 Shared03.fact998 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact14 : ¬(PrespectralSpace (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1242 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1250 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact1014 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact18 : ¬(Finite (sp46)) :=
  propLogic29 _ _ _ Shared03.fact994 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact19 : ¬(Countable (sp46)) :=
  propLogic29 _ _ _ Shared03.fact990 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact20 : ¬(FirstCountableTopology (sp46)) :=
  propLogic29 _ _ _ Shared03.fact995 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact21 : ¬(SecondCountableTopology (sp46)) :=
  propLogic29 _ _ _ Shared03.fact1002 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact22 : ¬(BaireSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact974 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact23 : T0Space (sp46) :=
  propLogic31 _ _ _ Shared03.fact785 Shared03.fact1006 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact24 : TopologyByExample.TDSpace (sp61) :=
  propLogic31 _ _ _ Shared03.fact1638 Shared03.fact1004 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact25 : ¬(T1Space (sp61)) :=
  propLogic29 _ _ _ Shared03.fact1008 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact997 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact27 : ¬(T2Space (sp61)) :=
  propLogic29 _ _ _ Shared03.fact1010 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact991 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact1011 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact1003 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic27 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic27 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic27 _ _ _ Shared02.fact192 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic27 _ _ _ Shared02.fact198 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic31 _ _ _ Shared03.fact1612 Shared03.fact986 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact36 : ¬(CompactSpace (sp61)) :=
  propLogic27 _ _ _ Shared02.fact207 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact37 : LocallyCompactSpace (sp61) :=
  propLogic31 _ _ _ Shared00.fact781 Shared03.fact998 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact38 : ¬(PrespectralSpace (sp61)) :=
  propLogic27 _ _ _ Shared02.fact210 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic31 _ _ _ Shared00.fact766 Shared03.fact978 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic27 _ _ _ Shared02.fact253 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic27 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact42 : ¬(Finite (sp61)) :=
  propLogic27 _ _ _ Shared02.fact242 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact43 : ¬(Countable (sp61)) :=
  propLogic27 _ _ _ Shared03.fact1620 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact44 : ¬(FirstCountableTopology (sp61)) :=
  propLogic29 _ _ _ Shared03.fact995 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact45 : ¬(SecondCountableTopology (sp61)) :=
  propLogic29 _ _ _ Shared03.fact1002 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact46 : ¬(BaireSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact974 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact47 : T0Space (sp61) :=
  propLogic31 _ _ _ Shared03.fact1643 Shared03.fact1006 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp69)))
private theorem fact48 : TopologyByExample.TDSpace (sp28) :=
  propLogic31 _ _ _ Shared02.fact481 Shared03.fact1004 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact49 : ¬(T1Space (sp28)) :=
  propLogic27 _ _ _ Shared02.fact487 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic27 _ _ _ Shared02.fact463 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact51 : ¬(T2Space (sp28)) :=
  propLogic27 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact52 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact991 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact1011 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact1003 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact55 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic29 _ _ _ Shared03.fact965 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact1001 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact972 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact975 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact59 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic31 _ _ _ Shared02.fact446 Shared03.fact986 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact60 : CompactSpace (sp28) :=
  propLogic31 _ _ _ Shared02.fact437 Shared03.fact980 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact61 : LocallyCompactSpace (sp28) :=
  propLogic31 _ _ _ Shared02.fact464 Shared03.fact998 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact62 : PrespectralSpace (sp28) :=
  propLogic31 _ _ _ Shared02.fact441 Shared03.fact983 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact63 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic31 _ _ _ Shared02.fact434 Shared03.fact978 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic27 _ _ _ Shared02.fact450 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic27 _ _ _ Shared02.fact494 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact66 : ¬(Finite (sp28)) :=
  propLogic27 _ _ _ Shared02.fact451 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact67 : ¬(Countable (sp28)) :=
  propLogic27 _ _ _ Shared02.fact448 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact68 : ¬(FirstCountableTopology (sp28)) :=
  propLogic29 _ _ _ Shared03.fact995 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact69 : ¬(SecondCountableTopology (sp28)) :=
  propLogic27 _ _ _ Shared02.fact470 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact70 : ¬(BaireSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact974 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact71 : T0Space (sp28) :=
  propLogic31 _ _ _ Shared02.fact484 Shared03.fact1006 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp69)))
private theorem fact72 : TopologyByExample.TDSpace (sp74) :=
  propLogic30 _ _ _ Shared03.fact1639 Shared03.fact999 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact73 : TopologyByExample.TDSpace (sp54) :=
  propLogic6 _ _ fact72 («conditional_rule.open-extension-t-d» (X := (sp74)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition74 : Nonempty (CofiniteTopology ℕ) := by
  have h152 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h152
  have h151 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h152
    exact (inferInstance))
  exact h151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition75 : Nonempty (CofiniteTopology ℝ) := by
  have h155 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h156 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h155
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h156
  have h157 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h155
    let h_uncountable := h156
    exact (inferInstance))
  let : Infinite ℝ := h157
  have h154 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h155
    let h_uncountable := h156
    let h_infinite := h157
    exact (inferInstance))
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition76 : Nonempty (sp74) := by
  have h153 : Nonempty (CofiniteTopology ℕ) := condition74
  let : Nonempty (CofiniteTopology ℕ) := h153
  have h158 : Nonempty (CofiniteTopology ℝ) := condition75
  let : Nonempty (CofiniteTopology ℝ) := h158
  have h150 : Nonempty (sp74) := inferInstance
  exact h150
private theorem fact77 : ¬(T1Space (sp54)) :=
  have _h159 : Nonempty (sp74) := condition76
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp74)))
private theorem fact78 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h162 : Nonempty (sp74) := condition76
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp74)))
private theorem fact79 : ¬(T2Space (sp54)) :=
  have _h165 : Nonempty (sp74) := condition76
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp74)))
private theorem fact80 : TopologyByExample.DSpace (sp74) :=
  propLogic30 _ _ _ Shared03.fact331 Shared03.fact967 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact81 : TopologyByExample.DSpace (sp54) :=
  propLogic6 _ _ fact80 («conditional_rule.open-extension-d-space» (X := (sp74)))
private theorem fact82 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  have _h173 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h174 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic33 _ _ _ _ _ Shared03.fact44 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact83 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic19 _ _ fact82 («conditional_rule.open-extension-well-filtered» (X := (sp74)))
private theorem fact84 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  have _h179 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h180 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ Shared03.fact353 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact85 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic19 _ _ fact84 («conditional_rule.open-extension-sober» (X := (sp74)))
private theorem fact86 : ¬(AlexandrovDiscrete (sp74)) :=
  have _h185 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h186 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ Shared03.fact933 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic19 _ _ fact86 («conditional_rule.open-extension-alexandrov» (X := (sp74)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  have _h191 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h192 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic33 _ _ _ _ _ Shared03.fact955 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact89 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic19 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp74)))
private theorem fact90 : ¬(TopologyByExample.BSpace (sp74)) :=
  have _h197 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h198 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ Shared03.fact936 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic19 _ _ fact90 («conditional_rule.open-extension-b-space» (X := (sp74)))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp74)) :=
  have _h203 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h204 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ Shared03.fact935 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact93 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic19 _ _ fact92 («conditional_rule.open-extension-c-space» (X := (sp74)))
private theorem fact94 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic30 _ _ _ Shared03.fact60 Shared03.fact985 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact95 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic6 _ _ fact94 («conditional_rule.open-extension-core-compact» (X := (sp74)))
private theorem fact96 : CompactSpace (sp54) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp74)))
private theorem fact97 : LocallyCompactSpace (sp74) :=
  propLogic30 _ _ _ Shared03.fact59 Shared03.fact984 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact98 : LocallyCompactSpace (sp54) :=
  propLogic6 _ _ fact97 («conditional_rule.open-extension-locally-compact» (X := (sp74)))
private theorem fact99 : PrespectralSpace (sp74) :=
  propLogic30 _ _ _ Shared03.fact57 Shared03.fact981 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact100 : PrespectralSpace (sp54) :=
  propLogic6 _ _ fact99 («conditional_rule.open-extension-compact-open-basis» (X := (sp74)))
private theorem fact101 : TopologicalSpace.NoetherianSpace (sp74) :=
  propLogic30 _ _ _ Shared03.fact56 Shared03.fact976 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact102 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp74)))
private theorem fact103 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic6 _ _ fact102 («conditional_rule.open-extension-coherent» (X := (sp74)))
private theorem fact104 : TopologicalSpace.NoetherianSpace (sp54) :=
  propLogic6 _ _ fact101 («conditional_rule.open-extension-noetherian» (X := (sp74)))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h230 : Nonempty (sp74) := condition76
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp74)))
private theorem fact106 : ¬(Finite (sp74)) :=
  have _h234 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h235 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ Shared03.fact950 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact107 : ¬(Finite (sp54)) :=
  propLogic19 _ _ fact106 («conditional_rule.open-extension-finite» (X := (sp74)))
private theorem fact108 : ¬(Countable (sp74)) :=
  have _h240 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h241 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic32 _ _ _ Shared03.fact989 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact109 : ¬(Countable (sp54)) :=
  propLogic19 _ _ fact108 («conditional_rule.open-extension-countable» (X := (sp74)))
private theorem fact110 : ¬(FirstCountableTopology (sp74)) :=
  have _h246 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic11 _ _ Shared03.fact962 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact111 : ¬(FirstCountableTopology (sp54)) :=
  propLogic19 _ _ fact110 («conditional_rule.open-extension-first-countable» (X := (sp74)))
private theorem fact112 : ¬(SecondCountableTopology (sp74)) :=
  have _h251 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic11 _ _ Shared03.fact992 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact113 : ¬(SecondCountableTopology (sp54)) :=
  propLogic19 _ _ fact112 («conditional_rule.open-extension-second-countable» (X := (sp74)))
private theorem fact114 : ¬(BaireSpace (sp74)) :=
  have _h256 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h257 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic58 _ _ _ _ _ _ _ Shared03.fact940 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact115 : ¬(BaireSpace (sp54)) :=
  propLogic19 _ _ fact114 («conditional_rule.open-extension-baire» (X := (sp74)))
private theorem fact116 : T0Space (sp74) :=
  propLogic30 _ _ _ Shared03.fact72 Shared03.fact1005 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact117 : T0Space (sp54) :=
  propLogic6 _ _ fact116 («conditional_rule.open-extension-t0» (X := (sp74)))
private theorem fact118 : T1Space (sp74) :=
  propLogic30 _ _ _ Shared03.fact36 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact119 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h267 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h268 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic65 _ _ _ Shared03.fact952 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact120 : ¬(T2Space (sp74)) :=
  have _h271 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h272 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ Shared03.fact38 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact121 : CompactSpace (sp74) :=
  propLogic30 _ _ _ Shared03.fact54 Shared03.fact979 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h277 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h278 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ Shared03.fact960 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact123 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact124 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ Shared03.fact56 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact125 : LocallyCompactSpace (sp55) :=
  propLogic31 _ _ _ Shared00.fact781 Shared02.fact1028 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact126 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp55)) :=
  propLogic6 _ _ fact125 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact127 : T1Space (sp55) :=
  propLogic31 _ _ _ Shared00.fact792 Shared02.fact1031 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic29 _ _ _ Shared02.fact1027 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact129 : ¬(T2Space (sp55)) :=
  propLogic29 _ _ _ Shared02.fact1032 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic27 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact131 : BaireSpace (sp55) :=
  propLogic31 _ _ _ Shared00.fact760 Shared02.fact1021 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact132 : TopologyByExample.TDSpace (sp30) :=
  propLogic6 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nonempty TopologyByExample.Telophase := by
  have h302 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty (sp46) := by
  have h303 : Nonempty TopologyByExample.Telophase := condition133
  let : Nonempty TopologyByExample.Telophase := h303
  have h301 : Nonempty (sp46) := inferInstance
  exact h301
private theorem fact135 : ¬(T1Space (sp30)) :=
  have _h304 : Nonempty (sp46) := condition134
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h307 : Nonempty (sp46) := condition134
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact137 : ¬(T2Space (sp30)) :=
  have _h310 : Nonempty (sp46) := condition134
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact138 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic19 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic19 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact140 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic19 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact141 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic18 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact142 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic25 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic19 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic19 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact145 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic6 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact146 : CompactSpace (sp30) :=
  propLogic6 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact147 : LocallyCompactSpace (sp30) :=
  propLogic6 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact148 : ¬(PrespectralSpace (sp30)) :=
  propLogic19 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact149 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic19 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic19 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h339 : Nonempty (sp46) := condition134
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact152 : ¬(Finite (sp30)) :=
  propLogic19 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact153 : ¬(Countable (sp30)) :=
  propLogic19 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact154 : ¬(FirstCountableTopology (sp30)) :=
  propLogic19 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact155 : ¬(SecondCountableTopology (sp30)) :=
  propLogic19 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact156 : BaireSpace (sp30) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact157 : T0Space (sp30) :=
  propLogic6 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact158 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1083 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact159 : ¬(T1Space (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1087 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1076 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact161 : ¬(T2Space (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1089 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact162 : TopologyByExample.DSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact777 Shared00.fact1070 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact163 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1090 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact164 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1082 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact165 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1044 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact166 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1080 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact167 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1051 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact168 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1054 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact169 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact766 Shared00.fact1065 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact170 : CompactSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact1244 Shared00.fact1060 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact171 : LocallyCompactSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact765 Shared00.fact1077 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact172 : ¬(PrespectralSpace (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact173 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1242 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic27 _ _ _ Shared03.fact1250 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1093 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact176 : ¬(Finite (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1073 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact177 : ¬(Countable (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1069 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact178 : ¬(FirstCountableTopology (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1074 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact179 : ¬(SecondCountableTopology (sp47)) :=
  propLogic29 _ _ _ Shared00.fact1081 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact180 : BaireSpace (sp47) :=
  propLogic31 _ _ _ Shared03.fact1717 Shared00.fact1053 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact181 : T0Space (sp47) :=
  propLogic31 _ _ _ Shared03.fact785 Shared00.fact1085 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp70)))
private theorem fact182 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1205 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact183 : ¬(T1Space (sp42)) :=
  propLogic27 _ _ _ Shared02.fact1280 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1027 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact185 : ¬(T2Space (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1032 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact186 : TopologyByExample.DSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact1198 Shared02.fact238 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact187 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact284 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact188 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact266 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact189 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1019 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1030 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1020 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1022 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact193 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact1195 Shared02.fact224 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact194 : CompactSpace (sp42) :=
  propLogic31 _ _ _ Shared02.fact1098 Shared02.fact1023 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact195 : LocallyCompactSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact1188 Shared02.fact1028 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact196 : PrespectralSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact1187 Shared02.fact1024 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact197 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact204 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1029 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1033 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact200 : ¬(Finite (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1026 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact201 : ¬(Countable (sp42)) :=
  propLogic29 _ _ _ Shared02.fact1025 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact202 : ¬(FirstCountableTopology (sp42)) :=
  propLogic29 _ _ _ Shared02.fact246 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact203 : ¬(SecondCountableTopology (sp42)) :=
  propLogic29 _ _ _ Shared02.fact261 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact204 : BaireSpace (sp42) :=
  propLogic31 _ _ _ Shared00.fact1221 Shared02.fact1021 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
private theorem fact205 : T0Space (sp42) :=
  propLogic31 _ _ _ Shared03.fact1197 Shared02.fact279 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h451 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h451
private theorem fact207 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h450 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h452 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition206
  propLogic28 _ _ _ Shared03.fact963 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact208 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h455 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h456 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition206
  propLogic33 _ _ _ _ _ Shared03.fact1000 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact209 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h459 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h460 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition206
  propLogic28 _ _ _ Shared03.fact971 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact210 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h463 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h464 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition206
  propLogic28 _ _ _ Shared03.fact970 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h467 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h468 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition206
  propLogic32 _ _ _ Shared03.fact920 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact212 : ¬(Finite (sp60)) :=
  have _h471 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h472 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition206
  propLogic28 _ _ _ Shared03.fact993 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact213 : ¬(SecondCountableTopology (sp60)) :=
  have _h475 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition206
  propLogic11 _ _ Shared03.fact992 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact214 : TopologyByExample.TDSpace (sp41) :=
  propLogic6 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty ℝ := by
  have h482 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition216 : Nonempty (ℝ × ℝ) := by
  have h483 : Nonempty ℝ := condition215
  let : Nonempty ℝ := h483
  have h484 : Nonempty ℝ := condition215
  let : Nonempty ℝ := h484
  have h481 : Nonempty (ℝ × ℝ) := inferInstance
  exact h481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition217 : Nonempty (sp61) := by
  have h485 : Nonempty (ℝ × ℝ) := condition216
  let : Nonempty (ℝ × ℝ) := h485
  have h480 : Nonempty (sp61) := inferInstance
  exact h480
private theorem fact218 : ¬(T1Space (sp41)) :=
  have _h486 : Nonempty (sp61) := condition217
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact219 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h489 : Nonempty (sp61) := condition217
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact220 : ¬(T2Space (sp41)) :=
  have _h492 : Nonempty (sp61) := condition217
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact221 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic19 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact222 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic19 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact223 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic19 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact224 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic18 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact225 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact226 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic19 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact227 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic19 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact228 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic6 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact229 : ¬(CompactSpace (sp41)) :=
  propLogic19 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact230 : LocallyCompactSpace (sp41) :=
  propLogic6 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact231 : ¬(PrespectralSpace (sp41)) :=
  propLogic19 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact232 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact233 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic19 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h521 : Nonempty (sp61) := condition217
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact235 : ¬(Finite (sp41)) :=
  propLogic19 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact236 : ¬(Countable (sp41)) :=
  propLogic19 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact237 : ¬(FirstCountableTopology (sp41)) :=
  propLogic19 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact238 : ¬(SecondCountableTopology (sp41)) :=
  propLogic19 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact239 : BaireSpace (sp41) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact240 : T0Space (sp41) :=
  propLogic6 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact241 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic29 _ _ _ Shared00.fact1083 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact242 : ¬(T1Space (sp62)) :=
  propLogic29 _ _ _ Shared00.fact1087 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact243 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic29 _ _ _ Shared00.fact1076 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact244 : ¬(T2Space (sp62)) :=
  propLogic29 _ _ _ Shared00.fact1089 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact245 : TopologyByExample.DSpace (sp62) :=
  propLogic31 _ _ _ Shared03.fact1626 Shared00.fact1070 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact246 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic29 _ _ _ Shared00.fact1090 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact247 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic29 _ _ _ Shared00.fact1082 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact248 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic27 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact249 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic27 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact250 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic27 _ _ _ Shared02.fact192 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact251 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic27 _ _ _ Shared02.fact198 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact252 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic31 _ _ _ Shared03.fact1612 Shared00.fact1065 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact253 : ¬(CompactSpace (sp62)) :=
  propLogic27 _ _ _ Shared02.fact207 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact254 : LocallyCompactSpace (sp62) :=
  propLogic31 _ _ _ Shared00.fact781 Shared00.fact1077 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact255 : ¬(PrespectralSpace (sp62)) :=
  propLogic27 _ _ _ Shared02.fact210 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact256 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic31 _ _ _ Shared00.fact766 Shared00.fact1057 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact257 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic27 _ _ _ Shared02.fact253 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact258 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic27 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact259 : ¬(Finite (sp62)) :=
  propLogic27 _ _ _ Shared02.fact242 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact260 : ¬(Countable (sp62)) :=
  propLogic27 _ _ _ Shared03.fact1620 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact261 : ¬(FirstCountableTopology (sp62)) :=
  propLogic29 _ _ _ Shared00.fact1074 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact262 : ¬(SecondCountableTopology (sp62)) :=
  propLogic29 _ _ _ Shared00.fact1081 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact263 : BaireSpace (sp62) :=
  propLogic31 _ _ _ Shared00.fact760 Shared00.fact1053 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact264 : T0Space (sp62) :=
  propLogic31 _ _ _ Shared03.fact1643 Shared00.fact1085 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp70)))
private theorem fact265 : TopologyByExample.TDSpace (sp64) :=
  propLogic87 _ _ _ Shared03.fact1638 Shared01.fact747 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact266 : ¬(T1Space (sp64)) :=
  propLogic17 _ _ _ Shared01.fact750 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact267 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact741 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact268 : ¬(T2Space (sp64)) :=
  propLogic17 _ _ _ Shared01.fact751 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact269 : TopologyByExample.DSpace (sp64) :=
  propLogic87 _ _ _ Shared03.fact1626 Shared01.fact737 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact270 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact752 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact271 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact745 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact272 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic19 _ _ Shared03.fact963 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℝ)))
private theorem fact273 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic17 _ _ _ fact272 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact274 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic19 _ _ Shared03.fact1000 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℝ)))
private theorem fact275 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic17 _ _ _ fact274 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact276 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic19 _ _ Shared03.fact971 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℝ)))
private theorem fact277 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic17 _ _ _ fact276 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact278 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic19 _ _ Shared03.fact970 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℝ)))
private theorem fact279 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic17 _ _ _ fact278 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact280 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic87 _ _ _ Shared03.fact1612 Shared01.fact734 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact281 : ¬(CompactSpace (sp64)) :=
  propLogic22 _ _ _ Shared02.fact207 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact282 : LocallyCompactSpace (sp64) :=
  propLogic87 _ _ _ Shared00.fact781 Shared01.fact742 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact283 : ¬(PrespectralSpace (sp64)) :=
  propLogic22 _ _ _ Shared02.fact210 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact284 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic87 _ _ _ Shared00.fact766 Shared01.fact729 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic22 _ _ _ Shared02.fact253 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact753 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact287 : ¬(Finite (sp73)) :=
  propLogic19 _ _ Shared03.fact993 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℝ)))
private theorem fact288 : ¬(Finite (sp64)) :=
  propLogic17 _ _ _ fact287 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact289 : ¬(Countable (sp73)) :=
  propLogic19 _ _ Shared03.fact989 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℝ)))
private theorem fact290 : ¬(Countable (sp64)) :=
  propLogic17 _ _ _ fact289 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact291 : ¬(FirstCountableTopology (sp64)) :=
  propLogic17 _ _ _ Shared01.fact739 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact292 : ¬(SecondCountableTopology (sp73)) :=
  propLogic19 _ _ Shared03.fact992 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
private theorem fact293 : ¬(SecondCountableTopology (sp64)) :=
  propLogic17 _ _ _ fact292 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact294 : BaireSpace (sp64) :=
  propLogic87 _ _ _ Shared00.fact760 Shared01.fact726 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact295 : T0Space (sp64) :=
  propLogic87 _ _ _ Shared03.fact1643 Shared01.fact749 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact296 : TopologyByExample.TDSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact1638 Shared03.fact999 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact297 : T1Space (sp75) :=
  propLogic87 _ _ _ Shared00.fact792 Shared03.fact966 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact996 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact299 : ¬(T2Space (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1009 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact300 : TopologyByExample.DSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact1626 Shared03.fact967 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact301 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact968 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact302 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact969 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact303 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic17 _ _ _ Shared03.fact963 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact304 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1000 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact971 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact306 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact970 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact307 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact1612 Shared03.fact985 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact308 : ¬(CompactSpace (sp75)) :=
  propLogic22 _ _ _ Shared02.fact207 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact309 : LocallyCompactSpace (sp75) :=
  propLogic87 _ _ _ Shared00.fact781 Shared03.fact984 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact310 : ¬(PrespectralSpace (sp75)) :=
  propLogic22 _ _ _ Shared02.fact210 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact311 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic87 _ _ _ Shared00.fact766 Shared02.fact350 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact312 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic22 _ _ _ Shared02.fact253 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic17 _ _ _ Shared03.fact1013 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact314 : ¬(Finite (sp75)) :=
  propLogic17 _ _ _ Shared03.fact993 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact315 : ¬(Countable (sp75)) :=
  propLogic17 _ _ _ Shared03.fact989 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact316 : ¬(FirstCountableTopology (sp75)) :=
  propLogic17 _ _ _ Shared03.fact962 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact317 : ¬(SecondCountableTopology (sp75)) :=
  propLogic17 _ _ _ Shared03.fact992 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact318 : BaireSpace (sp75) :=
  propLogic87 _ _ _ Shared00.fact760 Shared02.fact349 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact319 : T0Space (sp75) :=
  propLogic87 _ _ _ Shared03.fact1643 Shared03.fact1005 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact320 : TopologyByExample.TDSpace (sp65) :=
  propLogic6 _ _ fact296 («conditional_rule.open-extension-t-d» (X := (sp75)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition321 : Nonempty (sp75) := by
  have h697 : Nonempty (ℝ × ℝ) := condition216
  let : Nonempty (ℝ × ℝ) := h697
  have h696 : Nonempty (sp75) := inferInstance
  exact h696
private theorem fact322 : ¬(T1Space (sp65)) :=
  have _h698 : Nonempty (sp75) := condition321
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp75)))
private theorem fact323 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h701 : Nonempty (sp75) := condition321
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp75)))
private theorem fact324 : ¬(T2Space (sp65)) :=
  have _h704 : Nonempty (sp75) := condition321
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp75)))
private theorem fact325 : TopologyByExample.DSpace (sp65) :=
  propLogic6 _ _ fact300 («conditional_rule.open-extension-d-space» (X := (sp75)))
private theorem fact326 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic19 _ _ fact301 («conditional_rule.open-extension-well-filtered» (X := (sp75)))
private theorem fact327 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic19 _ _ fact302 («conditional_rule.open-extension-sober» (X := (sp75)))
private theorem fact328 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic19 _ _ fact303 («conditional_rule.open-extension-alexandrov» (X := (sp75)))
private theorem fact329 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic19 _ _ fact304 («conditional_rule.open-extension-scott» (X := (sp75)))
private theorem fact330 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic19 _ _ fact305 («conditional_rule.open-extension-b-space» (X := (sp75)))
private theorem fact331 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic19 _ _ fact306 («conditional_rule.open-extension-c-space» (X := (sp75)))
private theorem fact332 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic6 _ _ fact307 («conditional_rule.open-extension-core-compact» (X := (sp75)))
private theorem fact333 : CompactSpace (sp65) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp75)))
private theorem fact334 : LocallyCompactSpace (sp65) :=
  propLogic6 _ _ fact309 («conditional_rule.open-extension-locally-compact» (X := (sp75)))
private theorem fact335 : ¬(PrespectralSpace (sp65)) :=
  propLogic19 _ _ fact310 («conditional_rule.open-extension-compact-open-basis» (X := (sp75)))
private theorem fact336 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic6 _ _ fact311 («conditional_rule.open-extension-coherent» (X := (sp75)))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic19 _ _ fact312 («conditional_rule.open-extension-noetherian» (X := (sp75)))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h733 : Nonempty (sp75) := condition321
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact339 : ¬(Finite (sp65)) :=
  propLogic19 _ _ fact314 («conditional_rule.open-extension-finite» (X := (sp75)))
private theorem fact340 : ¬(Countable (sp65)) :=
  propLogic19 _ _ fact315 («conditional_rule.open-extension-countable» (X := (sp75)))
private theorem fact341 : ¬(FirstCountableTopology (sp65)) :=
  propLogic19 _ _ fact316 («conditional_rule.open-extension-first-countable» (X := (sp75)))
private theorem fact342 : ¬(SecondCountableTopology (sp65)) :=
  propLogic19 _ _ fact317 («conditional_rule.open-extension-second-countable» (X := (sp75)))
private theorem fact343 : BaireSpace (sp65) :=
  propLogic6 _ _ fact318 («conditional_rule.open-extension-baire» (X := (sp75)))
private theorem fact344 : T0Space (sp65) :=
  propLogic6 _ _ fact319 («conditional_rule.open-extension-t0» (X := (sp75)))
private theorem fact345 : TopologyByExample.TDSpace (sp16) :=
  propLogic6 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition346 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h752 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition347 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h753 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition346
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h753
  have h751 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition348 : Nonempty (sp28) := by
  have h754 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition347
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h754
  have h750 : Nonempty (sp28) := inferInstance
  exact h750
private theorem fact349 : ¬(T1Space (sp16)) :=
  have _h755 : Nonempty (sp28) := condition348
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h758 : Nonempty (sp28) := condition348
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact351 : ¬(T2Space (sp16)) :=
  have _h761 : Nonempty (sp28) := condition348
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic19 _ _ fact52 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic19 _ _ fact53 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic19 _ _ fact54 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic18 _ _ fact55 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic25 _ _ _ fact56 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic19 _ _ fact57 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic19 _ _ fact58 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic6 _ _ fact59 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact360 : CompactSpace (sp16) :=
  propLogic6 _ _ fact60 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact361 : LocallyCompactSpace (sp16) :=
  propLogic6 _ _ fact61 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact362 : PrespectralSpace (sp16) :=
  propLogic6 _ _ fact62 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact363 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic6 _ _ fact63 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic19 _ _ fact64 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h790 : Nonempty (sp28) := condition348
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact366 : ¬(Finite (sp16)) :=
  propLogic19 _ _ fact66 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact367 : ¬(Countable (sp16)) :=
  propLogic19 _ _ fact67 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact368 : ¬(FirstCountableTopology (sp16)) :=
  propLogic19 _ _ fact68 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact369 : ¬(SecondCountableTopology (sp16)) :=
  propLogic19 _ _ fact69 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact370 : BaireSpace (sp16) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact371 : T0Space (sp16) :=
  propLogic6 _ _ fact71 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact1083 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact373 : ¬(T1Space (sp29)) :=
  propLogic27 _ _ _ Shared02.fact487 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic27 _ _ _ Shared02.fact463 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact375 : ¬(T2Space (sp29)) :=
  propLogic27 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact376 : TopologyByExample.DSpace (sp29) :=
  propLogic31 _ _ _ Shared02.fact449 Shared00.fact1070 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact1090 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact1082 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic29 _ _ _ Shared00.fact1044 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact1080 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact1051 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact1054 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact383 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic31 _ _ _ Shared02.fact446 Shared00.fact1065 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact384 : CompactSpace (sp29) :=
  propLogic31 _ _ _ Shared02.fact437 Shared00.fact1060 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact385 : LocallyCompactSpace (sp29) :=
  propLogic31 _ _ _ Shared02.fact464 Shared00.fact1077 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact386 : PrespectralSpace (sp29) :=
  propLogic31 _ _ _ Shared02.fact441 Shared00.fact1062 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact387 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic31 _ _ _ Shared02.fact434 Shared00.fact1057 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic27 _ _ _ Shared02.fact450 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic27 _ _ _ Shared02.fact494 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact390 : ¬(Finite (sp29)) :=
  propLogic27 _ _ _ Shared02.fact451 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact391 : ¬(Countable (sp29)) :=
  propLogic27 _ _ _ Shared02.fact448 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact392 : ¬(FirstCountableTopology (sp29)) :=
  propLogic29 _ _ _ Shared00.fact1074 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact393 : ¬(SecondCountableTopology (sp29)) :=
  propLogic27 _ _ _ Shared02.fact470 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact394 : BaireSpace (sp29) :=
  propLogic31 _ _ _ Shared02.fact430 Shared00.fact1053 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact395 : T0Space (sp29) :=
  propLogic31 _ _ _ Shared02.fact484 Shared00.fact1085 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp70)))
private theorem fact396 : TopologyByExample.TDSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact481 Shared03.fact999 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact397 : ¬(T1Space (sp48)) :=
  propLogic22 _ _ _ Shared02.fact487 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact398 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact996 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact399 : ¬(T2Space (sp48)) :=
  propLogic17 _ _ _ Shared03.fact1009 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact400 : TopologyByExample.DSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact449 Shared03.fact967 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact401 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact968 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact402 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact969 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact403 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic17 _ _ _ Shared03.fact963 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact404 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact1000 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact405 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact971 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact406 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact970 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact407 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact446 Shared03.fact985 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact408 : CompactSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact437 Shared03.fact979 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact409 : LocallyCompactSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact464 Shared03.fact984 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact410 : PrespectralSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact441 Shared03.fact981 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact411 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact434 Shared02.fact350 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact412 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic22 _ _ _ Shared02.fact450 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact413 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact1013 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact414 : ¬(Finite (sp48)) :=
  propLogic17 _ _ _ Shared03.fact993 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact415 : ¬(Countable (sp48)) :=
  propLogic17 _ _ _ Shared03.fact989 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact416 : ¬(FirstCountableTopology (sp48)) :=
  propLogic17 _ _ _ Shared03.fact962 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact417 : ¬(SecondCountableTopology (sp48)) :=
  propLogic17 _ _ _ Shared03.fact992 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact418 : BaireSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact430 Shared02.fact349 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact419 : T0Space (sp48) :=
  propLogic87 _ _ _ Shared02.fact484 Shared03.fact1005 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact420 : TopologyByExample.TDSpace (sp44) :=
  propLogic6 _ _ Shared03.fact1004 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition421 : Nonempty TopologyByExample.NatUpperSpace := by
  have h905 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h905
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition422 : Nonempty (sp69) := by
  have h904 : Nonempty (CofiniteTopology ℝ) := condition75
  let : Nonempty (CofiniteTopology ℝ) := h904
  have h906 : Nonempty TopologyByExample.NatUpperSpace := condition421
  let : Nonempty TopologyByExample.NatUpperSpace := h906
  have h903 : Nonempty (sp69) := inferInstance
  exact h903
private theorem fact423 : ¬(T1Space (sp44)) :=
  have _h907 : Nonempty (sp69) := condition422
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact424 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h910 : Nonempty (sp69) := condition422
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact425 : ¬(T2Space (sp44)) :=
  have _h913 : Nonempty (sp69) := condition422
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact426 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic19 _ _ Shared03.fact991 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact427 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic19 _ _ Shared03.fact1011 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact428 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic19 _ _ Shared03.fact1003 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact429 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic18 _ _ Shared03.fact965 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact430 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact1001 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact431 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic19 _ _ Shared03.fact972 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact432 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic19 _ _ Shared03.fact975 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact433 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic6 _ _ Shared03.fact986 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact434 : CompactSpace (sp44) :=
  propLogic6 _ _ Shared03.fact980 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact435 : LocallyCompactSpace (sp44) :=
  propLogic6 _ _ Shared03.fact998 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact436 : PrespectralSpace (sp44) :=
  propLogic6 _ _ Shared03.fact983 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact437 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic6 _ _ Shared03.fact978 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact438 : TopologicalSpace.NoetherianSpace (sp44) :=
  propLogic6 _ _ Shared03.fact977 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact439 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h942 : Nonempty (sp69) := condition422
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact440 : ¬(Finite (sp44)) :=
  propLogic19 _ _ Shared03.fact994 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact441 : ¬(Countable (sp44)) :=
  propLogic19 _ _ Shared03.fact990 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact442 : ¬(FirstCountableTopology (sp44)) :=
  propLogic19 _ _ Shared03.fact995 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact443 : ¬(SecondCountableTopology (sp44)) :=
  propLogic19 _ _ Shared03.fact1002 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact444 : BaireSpace (sp44) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact445 : T0Space (sp44) :=
  propLogic6 _ _ Shared03.fact1006 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact446 : CompactSpace (sp73) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact447 : TopologicalSpace.NoetherianSpace (sp73) :=
  propLogic6 _ _ Shared03.fact976 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
private theorem fact448 : T2Space TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact449 : T1Space TopologyByExample.CohenModifiedPlank :=
  propLogic7 _ _ fact448 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact450 : TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank :=
  propLogic7 _ _ fact449 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact451 : TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank :=
  propLogic7 _ _ fact448 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact452 : TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank :=
  propLogic7 _ _ fact449 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact453 : TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact451 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact454 : TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank :=
  propLogic7 _ _ fact448 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact455 : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
private theorem fact456 : ¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact455 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact457 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank) :=
  propLogic8 _ _ _ fact450 fact456 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact458 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
private theorem fact459 : ¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact460 : ¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact459 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact461 : ¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact460 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact462 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic26 _ _ _ fact454 fact459 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact463 : ¬(CompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact464 : ¬(PrespectralSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact459 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact465 : TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank :=
  propLogic7 _ _ fact451 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact466 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact467 : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact468 : ¬(Countable TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_countable
private theorem fact469 : ¬(Finite TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact470 : ¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact471 : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank := TopologyByExample.CohenModifiedPlank.scatteredSpace
private theorem fact472 : BaireSpace TopologyByExample.CohenModifiedPlank :=
  propLogic7 _ _ fact471 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact473 : T0Space TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact471 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact474 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic19 _ _ Shared03.fact360 («conditional_rule.closed-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition475 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1005 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1005
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition476 : Nonempty (sp67) := by
  have h1004 : Nonempty (CofiniteTopology ℕ) := condition74
  let : Nonempty (CofiniteTopology ℕ) := h1004
  have h1006 : Nonempty TopologyByExample.NatTopScottSpace := condition475
  let : Nonempty TopologyByExample.NatTopScottSpace := h1006
  have h1003 : Nonempty (sp67) := inferInstance
  exact h1003
private theorem fact477 : ¬(T1Space (sp43)) :=
  have _h1007 : Nonempty (sp67) := condition476
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact478 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1010 : Nonempty (sp67) := condition476
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact479 : ¬(T2Space (sp43)) :=
  have _h1013 : Nonempty (sp67) := condition476
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact480 : TopologyByExample.DSpace (sp43) :=
  propLogic6 _ _ Shared03.fact333 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact481 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic19 _ _ Shared03.fact369 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact482 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic19 _ _ Shared03.fact356 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact483 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic18 _ _ Shared03.fact934 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact484 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic25 _ _ _ Shared03.fact956 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact485 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic19 _ _ Shared03.fact937 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact486 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic19 _ _ Shared03.fact942 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact487 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic6 _ _ Shared03.fact325 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact488 : CompactSpace (sp43) :=
  propLogic6 _ _ Shared03.fact945 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact489 : LocallyCompactSpace (sp43) :=
  propLogic6 _ _ Shared03.fact954 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact490 : PrespectralSpace (sp43) :=
  propLogic6 _ _ Shared03.fact946 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact491 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic6 _ _ Shared03.fact944 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact492 : TopologicalSpace.NoetherianSpace (sp43) :=
  propLogic6 _ _ Shared03.fact943 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact493 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1042 : Nonempty (sp67) := condition476
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact494 : ¬(Finite (sp43)) :=
  propLogic19 _ _ Shared03.fact951 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact495 : Countable (sp43) :=
  propLogic6 _ _ Shared03.fact947 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact496 : FirstCountableTopology (sp43) :=
  propLogic6 _ _ Shared03.fact341 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact497 : SecondCountableTopology (sp43) :=
  propLogic6 _ _ Shared03.fact350 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact498 : BaireSpace (sp43) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact499 : T0Space (sp43) :=
  propLogic6 _ _ Shared03.fact364 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact500 : TopologyByExample.TDSpace (sp72) :=
  propLogic6 _ _ Shared03.fact1639 («conditional_rule.closed-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact501 : ¬(T1Space (sp72)) :=
  have _h1059 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact502 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h1062 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact503 : ¬(T2Space (sp72)) :=
  have _h1065 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact504 : TopologyByExample.DSpace (sp72) :=
  propLogic6 _ _ Shared03.fact331 («conditional_rule.closed-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact505 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  propLogic19 _ _ Shared03.fact44 («conditional_rule.closed-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact506 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic19 _ _ Shared03.fact353 («conditional_rule.closed-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact507 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic18 _ _ Shared03.fact933 («conditional_rule.closed-extension-alexandrov-reflection» (X := (CofiniteTopology ℕ)))
private theorem fact508 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic25 _ _ _ Shared03.fact955 («conditional_rule.closed-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact509 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic19 _ _ Shared03.fact936 («conditional_rule.closed-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact510 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic19 _ _ Shared03.fact935 («conditional_rule.closed-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact511 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic6 _ _ Shared03.fact60 («conditional_rule.closed-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact512 : CompactSpace (sp72) :=
  propLogic6 _ _ Shared03.fact54 («conditional_rule.closed-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact513 : LocallyCompactSpace (sp72) :=
  propLogic6 _ _ Shared03.fact59 («conditional_rule.closed-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact514 : PrespectralSpace (sp72) :=
  propLogic6 _ _ Shared03.fact57 («conditional_rule.closed-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact515 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic6 _ _ Shared02.fact771 («conditional_rule.closed-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact516 : TopologicalSpace.NoetherianSpace (sp72) :=
  propLogic6 _ _ Shared03.fact56 («conditional_rule.closed-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h1094 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact518 : ¬(Finite (sp72)) :=
  propLogic19 _ _ Shared03.fact950 («conditional_rule.closed-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact519 : Countable (sp72) :=
  propLogic6 _ _ Shared03.fact62 («conditional_rule.closed-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact520 : FirstCountableTopology (sp72) :=
  propLogic6 _ _ Shared03.fact51 («conditional_rule.closed-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact521 : SecondCountableTopology (sp72) :=
  propLogic6 _ _ Shared03.fact50 («conditional_rule.closed-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact522 : BaireSpace (sp72) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact523 : T0Space (sp72) :=
  propLogic6 _ _ Shared03.fact72 («conditional_rule.closed-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact524 : TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic7 _ _ Shared03.fact499 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact525 : TopologyByExample.DSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic7 _ _ Shared03.fact499 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact526 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic38 _ _ _ Shared03.fact512 Shared03.fact495 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact527 : ¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ Shared03.fact491 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact528 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic113 _ _ _ _ Shared03.fact500 Shared03.fact512 Shared03.fact517 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact529 : ¬(TopologyByExample.CSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ _ Shared03.fact500 Shared03.fact517 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact530 : ¬(TopologyByExample.BSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ fact529 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact531 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ Shared03.fact509 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact532 : PreirreducibleSpace TopologyByExample.CountableCoreExample.Point := inferInstance
private theorem fact533 : LocallyConnectedSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic5 _ _ fact532 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact534 : ¬(ZeroDimensionalSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic53 _ _ _ fact533 fact527 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact535 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic28 _ _ _ Shared00.fact1702 («conditional_rule.sum-t-d» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact536 : ¬(T1Space (sp7)) :=
  propLogic28 _ _ _ Shared00.fact1706 («conditional_rule.sum-t1» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact537 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact534 («conditional_rule.sum-kc-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact538 : ¬(T2Space (sp7)) :=
  propLogic32 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact539 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic28 _ _ _ Shared00.fact1699 («conditional_rule.sum-d-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact540 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact536 («conditional_rule.sum-well-filtered» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact541 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic32 _ _ _ fact526 («conditional_rule.sum-sober» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact542 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic32 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact543 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic32 _ _ _ fact528 («conditional_rule.sum-scott» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact544 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic32 _ _ _ fact530 («conditional_rule.sum-b-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact545 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic32 _ _ _ fact529 («conditional_rule.sum-c-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact546 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic83 _ _ _ Shared00.fact1693 Shared03.fact512 («conditional_rule.sum-core-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact547 : ¬(CompactSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact533 («conditional_rule.sum-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact548 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact495 («conditional_rule.sum-locally-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact549 : ¬(PrespectralSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact496 («conditional_rule.sum-compact-open-basis» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact550 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact509 («conditional_rule.sum-coherent» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic32 _ _ _ fact531 («conditional_rule.sum-noetherian» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact552 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic32 _ _ _ fact534 («conditional_rule.sum-zero-dimensional» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact553 : ¬(Finite (sp7)) :=
  propLogic32 _ _ _ Shared03.fact518 («conditional_rule.sum-finite» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact554 : Countable (sp7) :=
  propLogic83 _ _ _ Shared00.fact1696 Shared03.fact500 («conditional_rule.sum-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact555 : ¬(FirstCountableTopology (sp7)) :=
  propLogic32 _ _ _ Shared03.fact491 («conditional_rule.sum-first-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact556 : ¬(SecondCountableTopology (sp7)) :=
  propLogic32 _ _ _ Shared03.fact517 («conditional_rule.sum-second-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact557 : ¬(BaireSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact505 («conditional_rule.sum-baire» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact558 : T0Space (sp7) :=
  propLogic83 _ _ _ Shared00.fact1705 Shared03.fact526 («conditional_rule.sum-t0» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact559 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact560 : ¬(T1Space (sp49)) :=
  propLogic32 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact561 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact534 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact562 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact563 : TopologyByExample.DSpace (sp49) :=
  propLogic83 _ _ _ fact525 Shared03.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact564 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact536 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact565 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic28 _ _ _ fact526 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact566 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact567 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ fact528 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact568 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic28 _ _ _ fact530 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact569 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic28 _ _ _ fact529 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact570 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact512 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact571 : ¬(CompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact533 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact572 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact495 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact573 : ¬(PrespectralSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact496 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact574 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact509 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact575 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ fact531 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact576 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ fact534 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact577 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared03.fact518 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact578 : Countable (sp49) :=
  propLogic83 _ _ _ Shared03.fact500 Shared03.fact338 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact579 : ¬(FirstCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared03.fact491 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact580 : ¬(SecondCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared03.fact517 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact581 : ¬(BaireSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact505 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact582 : T0Space (sp49) :=
  propLogic83 _ _ _ Shared03.fact526 Shared03.fact363 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact583 : TopologyByExample.TDSpace (sp51) :=
  propLogic83 _ _ _ fact524 Shared03.fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : ¬(T1Space (sp51)) :=
  propLogic32 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact534 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(T2Space (sp51)) :=
  propLogic28 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact587 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact588 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact536 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact589 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic28 _ _ _ fact526 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic28 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact591 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic28 _ _ _ fact528 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact592 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic28 _ _ _ fact530 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact593 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic28 _ _ _ fact529 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact594 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic83 _ _ _ Shared03.fact512 Shared03.fact215 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact595 : ¬(CompactSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact533 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact596 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact495 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact597 : ¬(PrespectralSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact496 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact598 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact509 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact599 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic28 _ _ _ fact531 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact600 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic28 _ _ _ fact534 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact601 : ¬(Finite (sp51)) :=
  propLogic28 _ _ _ Shared03.fact518 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact602 : Countable (sp51) :=
  propLogic83 _ _ _ Shared03.fact500 Shared03.fact243 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact603 : ¬(FirstCountableTopology (sp51)) :=
  propLogic28 _ _ _ Shared03.fact491 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact604 : ¬(SecondCountableTopology (sp51)) :=
  propLogic28 _ _ _ Shared03.fact517 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact605 : ¬(BaireSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact505 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact606 : T0Space (sp51) :=
  propLogic83 _ _ _ Shared03.fact526 Shared03.fact247 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact607 : TopologyByExample.TDSpace (sp52) :=
  propLogic83 _ _ _ fact524 Shared03.fact1310 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact608 : ¬(T1Space (sp52)) :=
  propLogic32 _ _ _ Shared03.fact1312 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact609 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact534 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact610 : ¬(T2Space (sp52)) :=
  propLogic28 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact611 : TopologyByExample.DSpace (sp52) :=
  propLogic83 _ _ _ fact525 Shared03.fact1307 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact612 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact536 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact613 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic28 _ _ _ fact526 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact614 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic28 _ _ _ fact527 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact615 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic28 _ _ _ fact528 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact616 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic28 _ _ _ fact530 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact617 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic28 _ _ _ fact529 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact618 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic83 _ _ _ Shared03.fact512 Shared03.fact1301 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact619 : ¬(CompactSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact533 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact620 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact495 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact621 : ¬(PrespectralSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact496 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact622 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact509 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact623 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ fact531 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact624 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ fact534 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact625 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ Shared03.fact518 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact626 : Countable (sp52) :=
  propLogic83 _ _ _ Shared03.fact500 Shared03.fact1303 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact627 : ¬(FirstCountableTopology (sp52)) :=
  propLogic28 _ _ _ Shared03.fact491 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact628 : ¬(SecondCountableTopology (sp52)) :=
  propLogic28 _ _ _ Shared03.fact517 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact629 : ¬(BaireSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact505 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact630 : T0Space (sp52) :=
  propLogic83 _ _ _ Shared03.fact526 Shared03.fact1304 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact631 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1233 («conditional_rule.sum-t-d» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact632 : ¬(T1Space (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1238 («conditional_rule.sum-t1» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact633 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact520 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact634 : ¬(T2Space (sp3)) :=
  propLogic32 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact635 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1229 («conditional_rule.sum-d-space» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact636 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact531 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact637 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact638 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic32 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact639 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact522 («conditional_rule.sum-scott» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact640 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact498 («conditional_rule.sum-b-space» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact641 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact642 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic83 _ _ _ Shared03.fact1219 Shared03.fact513 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact643 : CompactSpace (sp3) :=
  propLogic83 _ _ _ Shared03.fact1214 Shared03.fact511 («conditional_rule.sum-compact» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact644 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact507 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact645 : ¬(PrespectralSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact646 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact510 («conditional_rule.sum-coherent» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact647 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact521 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact648 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact532 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact649 : ¬(Finite (sp3)) :=
  propLogic32 _ _ _ Shared03.fact519 («conditional_rule.sum-finite» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact650 : Countable (sp3) :=
  propLogic83 _ _ _ Shared03.fact1222 Shared03.fact514 («conditional_rule.sum-countable» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact651 : ¬(FirstCountableTopology (sp3)) :=
  propLogic32 _ _ _ Shared03.fact492 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact652 : ¬(SecondCountableTopology (sp3)) :=
  propLogic32 _ _ _ Shared03.fact523 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact653 : ¬(BaireSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact506 («conditional_rule.sum-baire» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact654 : T0Space (sp3) :=
  propLogic83 _ _ _ Shared03.fact1236 Shared03.fact527 («conditional_rule.sum-t0» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp56)))
private theorem fact655 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic28 _ _ _ Shared00.fact1341 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact656 : ¬(T1Space (sp0)) :=
  propLogic28 _ _ _ Shared00.fact1348 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact657 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact424 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact658 : ¬(T2Space (sp0)) :=
  propLogic32 _ _ _ Shared00.fact435 («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact659 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic28 _ _ _ Shared00.fact1338 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact660 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact437 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact661 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact428 («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact662 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic32 _ _ _ Shared00.fact394 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact663 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact426 («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact664 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact400 («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact665 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact405 («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact666 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic83 _ _ _ Shared00.fact1332 Shared00.fact412 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact667 : CompactSpace (sp0) :=
  propLogic83 _ _ _ Shared00.fact1329 Shared00.fact409 («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact668 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact404 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact669 : ¬(PrespectralSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact399 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact670 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact408 («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact671 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact425 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact672 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact673 : ¬(Finite (sp0)) :=
  propLogic32 _ _ _ Shared00.fact423 («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact674 : Countable (sp0) :=
  propLogic83 _ _ _ Shared00.fact1335 Shared00.fact415 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact675 : ¬(FirstCountableTopology (sp0)) :=
  propLogic32 _ _ _ Shared00.fact393 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact676 : ¬(SecondCountableTopology (sp0)) :=
  propLogic32 _ _ _ Shared00.fact427 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact677 : BaireSpace (sp0) :=
  propLogic83 _ _ _ Shared00.fact1323 Shared00.fact402 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact678 : T0Space (sp0) :=
  propLogic83 _ _ _ Shared00.fact1344 Shared00.fact432 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp36)))
private theorem fact679 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic28 _ _ _ Shared01.fact1734 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact680 : ¬(T1Space (sp12)) :=
  propLogic28 _ _ _ Shared01.fact1736 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact681 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact520 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact682 : ¬(T2Space (sp12)) :=
  propLogic32 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact683 : TopologyByExample.DSpace (sp12) :=
  propLogic83 _ _ _ Shared01.fact1733 Shared03.fact516 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact684 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact531 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact685 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact686 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic32 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact687 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact522 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact688 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact498 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact689 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact690 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic83 _ _ _ Shared01.fact1731 Shared03.fact513 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact691 : CompactSpace (sp12) :=
  propLogic83 _ _ _ Shared01.fact1730 Shared03.fact511 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact692 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact507 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact693 : ¬(PrespectralSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact694 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact510 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact695 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact521 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact696 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact532 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact697 : ¬(Finite (sp12)) :=
  propLogic32 _ _ _ Shared03.fact519 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact698 : ¬(Countable (sp12)) :=
  propLogic28 _ _ _ Shared01.fact1732 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact699 : ¬(FirstCountableTopology (sp12)) :=
  propLogic32 _ _ _ Shared03.fact492 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact700 : ¬(SecondCountableTopology (sp12)) :=
  propLogic32 _ _ _ Shared03.fact523 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact701 : ¬(BaireSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact506 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact702 : T0Space (sp12) :=
  propLogic83 _ _ _ Shared01.fact1735 Shared03.fact527 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp56)))
private theorem fact703 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic28 _ _ _ fact158 («conditional_rule.sum-t-d» (X := (sp47)) (Y := (sp36)))
private theorem fact704 : ¬(T1Space (sp5)) :=
  propLogic28 _ _ _ fact159 («conditional_rule.sum-t1» (X := (sp47)) (Y := (sp36)))
private theorem fact705 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact424 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := (sp36)))
private theorem fact706 : ¬(T2Space (sp5)) :=
  propLogic32 _ _ _ Shared00.fact435 («conditional_rule.sum-t2» (X := (sp47)) (Y := (sp36)))
private theorem fact707 : TopologyByExample.DSpace (sp5) :=
  propLogic83 _ _ _ fact162 Shared00.fact419 («conditional_rule.sum-d-space» (X := (sp47)) (Y := (sp36)))
private theorem fact708 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact437 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := (sp36)))
private theorem fact709 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact428 («conditional_rule.sum-sober» (X := (sp47)) (Y := (sp36)))
private theorem fact710 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic32 _ _ _ Shared00.fact394 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := (sp36)))
private theorem fact711 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact426 («conditional_rule.sum-scott» (X := (sp47)) (Y := (sp36)))
private theorem fact712 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact400 («conditional_rule.sum-b-space» (X := (sp47)) (Y := (sp36)))
private theorem fact713 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact405 («conditional_rule.sum-c-space» (X := (sp47)) (Y := (sp36)))
private theorem fact714 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic83 _ _ _ fact169 Shared00.fact412 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := (sp36)))
private theorem fact715 : CompactSpace (sp5) :=
  propLogic83 _ _ _ fact170 Shared00.fact409 («conditional_rule.sum-compact» (X := (sp47)) (Y := (sp36)))
private theorem fact716 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact404 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := (sp36)))
private theorem fact717 : ¬(PrespectralSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact399 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := (sp36)))
private theorem fact718 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact408 («conditional_rule.sum-coherent» (X := (sp47)) (Y := (sp36)))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact425 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := (sp36)))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic32 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := (sp36)))
private theorem fact721 : ¬(Finite (sp5)) :=
  propLogic32 _ _ _ Shared00.fact423 («conditional_rule.sum-finite» (X := (sp47)) (Y := (sp36)))
private theorem fact722 : ¬(Countable (sp5)) :=
  propLogic28 _ _ _ fact177 («conditional_rule.sum-countable» (X := (sp47)) (Y := (sp36)))
private theorem fact723 : ¬(FirstCountableTopology (sp5)) :=
  propLogic32 _ _ _ Shared00.fact393 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := (sp36)))
private theorem fact724 : ¬(SecondCountableTopology (sp5)) :=
  propLogic32 _ _ _ Shared00.fact427 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := (sp36)))
private theorem fact725 : BaireSpace (sp5) :=
  propLogic83 _ _ _ fact180 Shared00.fact402 («conditional_rule.sum-baire» (X := (sp47)) (Y := (sp36)))
private theorem fact726 : T0Space (sp5) :=
  propLogic83 _ _ _ fact181 Shared00.fact432 («conditional_rule.sum-t0» (X := (sp47)) (Y := (sp36)))
private theorem fact727 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic32 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact728 : ¬(T1Space (sp34)) :=
  propLogic32 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact729 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact520 («conditional_rule.sum-kc-space» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact730 : ¬(T2Space (sp34)) :=
  propLogic28 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact731 : TopologyByExample.DSpace (sp34) :=
  propLogic83 _ _ _ Shared03.fact516 Shared03.fact332 («conditional_rule.sum-d-space» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact732 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact531 («conditional_rule.sum-well-filtered» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact733 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact734 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic28 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact735 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact522 («conditional_rule.sum-scott» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact736 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact498 («conditional_rule.sum-b-space» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact737 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact738 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic83 _ _ _ Shared03.fact513 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact739 : CompactSpace (sp34) :=
  propLogic83 _ _ _ Shared03.fact511 Shared03.fact394 («conditional_rule.sum-compact» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact740 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact507 («conditional_rule.sum-locally-compact» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact741 : ¬(PrespectralSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact742 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact510 («conditional_rule.sum-coherent» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact743 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact521 («conditional_rule.sum-noetherian» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact744 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact532 («conditional_rule.sum-zero-dimensional» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact745 : ¬(Finite (sp34)) :=
  propLogic28 _ _ _ Shared03.fact519 («conditional_rule.sum-finite» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact746 : Countable (sp34) :=
  propLogic83 _ _ _ Shared03.fact514 Shared03.fact338 («conditional_rule.sum-countable» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact747 : ¬(FirstCountableTopology (sp34)) :=
  propLogic28 _ _ _ Shared03.fact492 («conditional_rule.sum-first-countable» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact748 : ¬(SecondCountableTopology (sp34)) :=
  propLogic28 _ _ _ Shared03.fact523 («conditional_rule.sum-second-countable» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact749 : ¬(BaireSpace (sp34)) :=
  propLogic28 _ _ _ Shared03.fact506 («conditional_rule.sum-baire» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact750 : T0Space (sp34) :=
  propLogic83 _ _ _ Shared03.fact527 Shared03.fact363 («conditional_rule.sum-t0» (X := (sp56)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact751 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic32 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact752 : ¬(T1Space (sp19)) :=
  propLogic32 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact753 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact424 («conditional_rule.sum-kc-space» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact754 : ¬(T2Space (sp19)) :=
  propLogic28 _ _ _ Shared00.fact435 («conditional_rule.sum-t2» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact755 : TopologyByExample.DSpace (sp19) :=
  propLogic83 _ _ _ Shared00.fact419 Shared03.fact332 («conditional_rule.sum-d-space» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact437 («conditional_rule.sum-well-filtered» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact757 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact428 («conditional_rule.sum-sober» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact758 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic28 _ _ _ Shared00.fact394 («conditional_rule.sum-alexandrov» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact759 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact426 («conditional_rule.sum-scott» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact760 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact400 («conditional_rule.sum-b-space» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact761 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact405 («conditional_rule.sum-c-space» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact762 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic83 _ _ _ Shared00.fact412 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact763 : CompactSpace (sp19) :=
  propLogic83 _ _ _ Shared00.fact409 Shared03.fact394 («conditional_rule.sum-compact» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact764 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact404 («conditional_rule.sum-locally-compact» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact765 : ¬(PrespectralSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact399 («conditional_rule.sum-compact-open-basis» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact766 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact408 («conditional_rule.sum-coherent» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact425 («conditional_rule.sum-noetherian» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic28 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact769 : ¬(Finite (sp19)) :=
  propLogic28 _ _ _ Shared00.fact423 («conditional_rule.sum-finite» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact770 : Countable (sp19) :=
  propLogic83 _ _ _ Shared00.fact415 Shared03.fact338 («conditional_rule.sum-countable» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact771 : ¬(FirstCountableTopology (sp19)) :=
  propLogic28 _ _ _ Shared00.fact393 («conditional_rule.sum-first-countable» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact772 : ¬(SecondCountableTopology (sp19)) :=
  propLogic28 _ _ _ Shared00.fact427 («conditional_rule.sum-second-countable» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact773 : BaireSpace (sp19) :=
  propLogic83 _ _ _ Shared00.fact402 Shared03.fact1394 («conditional_rule.sum-baire» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact774 : T0Space (sp19) :=
  propLogic83 _ _ _ Shared00.fact432 Shared03.fact363 («conditional_rule.sum-t0» (X := (sp36)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact775 : TopologyByExample.TDSpace (sp13) :=
  propLogic83 _ _ _ fact0 Shared03.fact525 («conditional_rule.sum-t-d» (X := (sp46)) (Y := (sp56)))
private theorem fact776 : ¬(T1Space (sp13)) :=
  propLogic28 _ _ _ fact1 («conditional_rule.sum-t1» (X := (sp46)) (Y := (sp56)))
private theorem fact777 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact520 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := (sp56)))
private theorem fact778 : ¬(T2Space (sp13)) :=
  propLogic32 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := (sp46)) (Y := (sp56)))
private theorem fact779 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic28 _ _ _ fact4 («conditional_rule.sum-d-space» (X := (sp46)) (Y := (sp56)))
private theorem fact780 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact531 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := (sp56)))
private theorem fact781 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := (sp46)) (Y := (sp56)))
private theorem fact782 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic32 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := (sp56)))
private theorem fact783 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact522 («conditional_rule.sum-scott» (X := (sp46)) (Y := (sp56)))
private theorem fact784 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact498 («conditional_rule.sum-b-space» (X := (sp46)) (Y := (sp56)))
private theorem fact785 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (sp46)) (Y := (sp56)))
private theorem fact786 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic83 _ _ _ fact11 Shared03.fact513 («conditional_rule.sum-core-compact» (X := (sp46)) (Y := (sp56)))
private theorem fact787 : CompactSpace (sp13) :=
  propLogic83 _ _ _ fact12 Shared03.fact511 («conditional_rule.sum-compact» (X := (sp46)) (Y := (sp56)))
private theorem fact788 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact507 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := (sp56)))
private theorem fact789 : ¬(PrespectralSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := (sp56)))
private theorem fact790 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact510 («conditional_rule.sum-coherent» (X := (sp46)) (Y := (sp56)))
private theorem fact791 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact521 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := (sp56)))
private theorem fact792 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact532 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := (sp56)))
private theorem fact793 : ¬(Finite (sp13)) :=
  propLogic32 _ _ _ Shared03.fact519 («conditional_rule.sum-finite» (X := (sp46)) (Y := (sp56)))
private theorem fact794 : ¬(Countable (sp13)) :=
  propLogic28 _ _ _ fact19 («conditional_rule.sum-countable» (X := (sp46)) (Y := (sp56)))
private theorem fact795 : ¬(FirstCountableTopology (sp13)) :=
  propLogic32 _ _ _ Shared03.fact492 («conditional_rule.sum-first-countable» (X := (sp46)) (Y := (sp56)))
private theorem fact796 : ¬(SecondCountableTopology (sp13)) :=
  propLogic32 _ _ _ Shared03.fact523 («conditional_rule.sum-second-countable» (X := (sp46)) (Y := (sp56)))
private theorem fact797 : ¬(BaireSpace (sp13)) :=
  propLogic32 _ _ _ Shared03.fact506 («conditional_rule.sum-baire» (X := (sp46)) (Y := (sp56)))
private theorem fact798 : T0Space (sp13) :=
  propLogic83 _ _ _ fact23 Shared03.fact527 («conditional_rule.sum-t0» (X := (sp46)) (Y := (sp56)))
private theorem fact799 : TopologyByExample.TDSpace (sp1) :=
  propLogic83 _ _ _ fact132 Shared00.fact429 («conditional_rule.sum-t-d» (X := (sp30)) (Y := (sp36)))
private theorem fact800 : ¬(T1Space (sp1)) :=
  propLogic28 _ _ _ fact135 («conditional_rule.sum-t1» (X := (sp30)) (Y := (sp36)))
private theorem fact801 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic28 _ _ _ fact136 («conditional_rule.sum-kc-space» (X := (sp30)) (Y := (sp36)))
private theorem fact802 : ¬(T2Space (sp1)) :=
  propLogic28 _ _ _ fact137 («conditional_rule.sum-t2» (X := (sp30)) (Y := (sp36)))
private theorem fact803 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic28 _ _ _ fact138 («conditional_rule.sum-d-space» (X := (sp30)) (Y := (sp36)))
private theorem fact804 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic28 _ _ _ fact139 («conditional_rule.sum-well-filtered» (X := (sp30)) (Y := (sp36)))
private theorem fact805 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic28 _ _ _ fact140 («conditional_rule.sum-sober» (X := (sp30)) (Y := (sp36)))
private theorem fact806 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic28 _ _ _ fact141 («conditional_rule.sum-alexandrov» (X := (sp30)) (Y := (sp36)))
private theorem fact807 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic28 _ _ _ fact142 («conditional_rule.sum-scott» (X := (sp30)) (Y := (sp36)))
private theorem fact808 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic28 _ _ _ fact143 («conditional_rule.sum-b-space» (X := (sp30)) (Y := (sp36)))
private theorem fact809 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic28 _ _ _ fact144 («conditional_rule.sum-c-space» (X := (sp30)) (Y := (sp36)))
private theorem fact810 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic83 _ _ _ fact145 Shared00.fact412 («conditional_rule.sum-core-compact» (X := (sp30)) (Y := (sp36)))
private theorem fact811 : CompactSpace (sp1) :=
  propLogic83 _ _ _ fact146 Shared00.fact409 («conditional_rule.sum-compact» (X := (sp30)) (Y := (sp36)))
private theorem fact812 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic32 _ _ _ Shared00.fact404 («conditional_rule.sum-locally-compact» (X := (sp30)) (Y := (sp36)))
private theorem fact813 : ¬(PrespectralSpace (sp1)) :=
  propLogic28 _ _ _ fact148 («conditional_rule.sum-compact-open-basis» (X := (sp30)) (Y := (sp36)))
private theorem fact814 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic28 _ _ _ fact149 («conditional_rule.sum-coherent» (X := (sp30)) (Y := (sp36)))
private theorem fact815 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic28 _ _ _ fact150 («conditional_rule.sum-noetherian» (X := (sp30)) (Y := (sp36)))
private theorem fact816 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic28 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (sp30)) (Y := (sp36)))
private theorem fact817 : ¬(Finite (sp1)) :=
  propLogic28 _ _ _ fact152 («conditional_rule.sum-finite» (X := (sp30)) (Y := (sp36)))
private theorem fact818 : ¬(Countable (sp1)) :=
  propLogic28 _ _ _ fact153 («conditional_rule.sum-countable» (X := (sp30)) (Y := (sp36)))
private theorem fact819 : ¬(FirstCountableTopology (sp1)) :=
  propLogic28 _ _ _ fact154 («conditional_rule.sum-first-countable» (X := (sp30)) (Y := (sp36)))
private theorem fact820 : ¬(SecondCountableTopology (sp1)) :=
  propLogic28 _ _ _ fact155 («conditional_rule.sum-second-countable» (X := (sp30)) (Y := (sp36)))
private theorem fact821 : BaireSpace (sp1) :=
  propLogic83 _ _ _ fact156 Shared00.fact402 («conditional_rule.sum-baire» (X := (sp30)) (Y := (sp36)))
private theorem fact822 : T0Space (sp1) :=
  propLogic83 _ _ _ fact157 Shared00.fact432 («conditional_rule.sum-t0» (X := (sp30)) (Y := (sp36)))
private theorem fact823 : TopologyByExample.TDSpace (sp37) :=
  propLogic83 _ _ _ Shared03.fact525 Shared03.fact252 («conditional_rule.sum-t-d» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact824 : ¬(T1Space (sp37)) :=
  propLogic32 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact825 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact520 («conditional_rule.sum-kc-space» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact826 : ¬(T2Space (sp37)) :=
  propLogic28 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact827 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic32 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact828 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact531 («conditional_rule.sum-well-filtered» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact829 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact830 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic28 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact831 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact522 («conditional_rule.sum-scott» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact832 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact498 («conditional_rule.sum-b-space» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact833 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact834 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic83 _ _ _ Shared03.fact513 Shared03.fact215 («conditional_rule.sum-core-compact» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact835 : CompactSpace (sp37) :=
  propLogic83 _ _ _ Shared03.fact511 Shared03.fact397 («conditional_rule.sum-compact» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact836 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact507 («conditional_rule.sum-locally-compact» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact837 : ¬(PrespectralSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact838 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact510 («conditional_rule.sum-coherent» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact839 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact521 («conditional_rule.sum-noetherian» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact840 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact532 («conditional_rule.sum-zero-dimensional» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact841 : ¬(Finite (sp37)) :=
  propLogic28 _ _ _ Shared03.fact519 («conditional_rule.sum-finite» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact842 : Countable (sp37) :=
  propLogic83 _ _ _ Shared03.fact514 Shared03.fact243 («conditional_rule.sum-countable» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact843 : ¬(FirstCountableTopology (sp37)) :=
  propLogic28 _ _ _ Shared03.fact492 («conditional_rule.sum-first-countable» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact844 : ¬(SecondCountableTopology (sp37)) :=
  propLogic28 _ _ _ Shared03.fact523 («conditional_rule.sum-second-countable» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact845 : ¬(BaireSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact506 («conditional_rule.sum-baire» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact846 : T0Space (sp37) :=
  propLogic83 _ _ _ Shared03.fact527 Shared03.fact247 («conditional_rule.sum-t0» (X := (sp56)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact847 : TopologyByExample.TDSpace (sp17) :=
  propLogic83 _ _ _ Shared00.fact429 Shared03.fact647 («conditional_rule.sum-t-d» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact848 : ¬(T1Space (sp17)) :=
  propLogic32 _ _ _ Shared03.fact648 («conditional_rule.sum-t1» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact849 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact424 («conditional_rule.sum-kc-space» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact850 : ¬(T2Space (sp17)) :=
  propLogic28 _ _ _ Shared00.fact435 («conditional_rule.sum-t2» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact851 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic32 _ _ _ Shared03.fact638 («conditional_rule.sum-d-space» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact852 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact437 («conditional_rule.sum-well-filtered» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact853 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact428 («conditional_rule.sum-sober» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact854 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic28 _ _ _ Shared00.fact394 («conditional_rule.sum-alexandrov» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact855 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact426 («conditional_rule.sum-scott» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact856 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact400 («conditional_rule.sum-b-space» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact857 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact405 («conditional_rule.sum-c-space» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact858 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic83 _ _ _ Shared00.fact412 Shared03.fact636 («conditional_rule.sum-core-compact» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact859 : CompactSpace (sp17) :=
  propLogic83 _ _ _ Shared00.fact409 Shared03.fact633 («conditional_rule.sum-compact» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact860 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact404 («conditional_rule.sum-locally-compact» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact861 : ¬(PrespectralSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact399 («conditional_rule.sum-compact-open-basis» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact862 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact408 («conditional_rule.sum-coherent» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact863 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact425 («conditional_rule.sum-noetherian» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact864 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic28 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact865 : ¬(Finite (sp17)) :=
  propLogic28 _ _ _ Shared00.fact423 («conditional_rule.sum-finite» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact866 : Countable (sp17) :=
  propLogic83 _ _ _ Shared00.fact415 Shared03.fact637 («conditional_rule.sum-countable» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact867 : ¬(FirstCountableTopology (sp17)) :=
  propLogic28 _ _ _ Shared00.fact393 («conditional_rule.sum-first-countable» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact868 : ¬(SecondCountableTopology (sp17)) :=
  propLogic28 _ _ _ Shared00.fact427 («conditional_rule.sum-second-countable» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact869 : BaireSpace (sp17) :=
  propLogic83 _ _ _ Shared00.fact402 Shared03.fact629 («conditional_rule.sum-baire» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact870 : T0Space (sp17) :=
  propLogic83 _ _ _ Shared00.fact432 Shared03.fact644 («conditional_rule.sum-t0» (X := (sp36)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact871 : TopologyByExample.TDSpace (sp8) :=
  propLogic87 _ _ _ Shared03.fact784 Shared03.fact525 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact872 : ¬(T1Space (sp8)) :=
  propLogic22 _ _ _ Shared03.fact789 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact873 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact520 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact874 : ¬(T2Space (sp8)) :=
  propLogic17 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact875 : TopologyByExample.DSpace (sp8) :=
  propLogic87 _ _ _ Shared03.fact780 Shared03.fact516 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact876 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact531 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact877 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact878 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic17 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact879 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact522 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact880 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact498 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact881 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact882 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic87 _ _ _ Shared03.fact768 Shared03.fact513 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact883 : CompactSpace (sp8) :=
  propLogic87 _ _ _ Shared03.fact764 Shared03.fact511 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact884 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact885 : ¬(PrespectralSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact886 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact510 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact887 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact521 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact888 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact532 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact889 : ¬(Finite (sp8)) :=
  propLogic17 _ _ _ Shared03.fact519 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact890 : ¬(Countable (sp8)) :=
  propLogic22 _ _ _ Shared03.fact775 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact891 : ¬(FirstCountableTopology (sp8)) :=
  propLogic17 _ _ _ Shared03.fact492 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact892 : ¬(SecondCountableTopology (sp8)) :=
  propLogic17 _ _ _ Shared03.fact523 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact893 : ¬(BaireSpace (sp8)) :=
  propLogic17 _ _ _ Shared03.fact506 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact894 : T0Space (sp8) :=
  propLogic87 _ _ _ Shared03.fact787 Shared03.fact527 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp56)))
private theorem fact895 : TopologyByExample.TDSpace (sp2) :=
  propLogic83 _ _ _ Shared00.fact158 Shared00.fact429 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact896 : ¬(T1Space (sp2)) :=
  propLogic28 _ _ _ Shared00.fact163 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact897 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact898 : ¬(T2Space (sp2)) :=
  propLogic28 _ _ _ Shared00.fact164 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact899 : TopologyByExample.DSpace (sp2) :=
  propLogic83 _ _ _ Shared00.fact134 Shared00.fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact900 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact901 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact154 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact902 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic28 _ _ _ Shared00.fact97 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact903 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact147 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact904 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact905 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact104 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact906 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic83 _ _ _ Shared00.fact122 Shared00.fact412 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact907 : CompactSpace (sp2) :=
  propLogic83 _ _ _ Shared00.fact112 Shared00.fact409 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact908 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic32 _ _ _ Shared00.fact404 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact909 : ¬(PrespectralSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact115 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact910 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact107 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact911 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact144 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic28 _ _ _ Shared00.fact167 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact913 : ¬(Finite (sp2)) :=
  propLogic28 _ _ _ Shared00.fact137 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact914 : ¬(Countable (sp2)) :=
  propLogic28 _ _ _ Shared00.fact128 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact915 : ¬(FirstCountableTopology (sp2)) :=
  propLogic28 _ _ _ Shared00.fact139 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact916 : ¬(SecondCountableTopology (sp2)) :=
  propLogic28 _ _ _ Shared00.fact150 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact917 : BaireSpace (sp2) :=
  propLogic83 _ _ _ Shared00.fact102 Shared00.fact402 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact918 : T0Space (sp2) :=
  propLogic83 _ _ _ Shared00.fact162 Shared00.fact432 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp36)))
private theorem fact919 : TopologyByExample.TDSpace (sp18) :=
  propLogic87 _ _ _ Shared00.fact429 Shared03.fact713 («conditional_rule.sum-t-d» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact920 : T1Space (sp18) :=
  propLogic87 _ _ _ Shared00.fact418 Shared03.fact704 («conditional_rule.sum-t1» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact424 («conditional_rule.sum-kc-space» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact922 : ¬(T2Space (sp18)) :=
  propLogic22 _ _ _ Shared00.fact435 («conditional_rule.sum-t2» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact923 : TopologyByExample.DSpace (sp18) :=
  propLogic87 _ _ _ Shared00.fact419 Shared03.fact705 («conditional_rule.sum-d-space» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact437 («conditional_rule.sum-well-filtered» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact925 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact428 («conditional_rule.sum-sober» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact926 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic22 _ _ _ Shared00.fact394 («conditional_rule.sum-alexandrov» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact426 («conditional_rule.sum-scott» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact400 («conditional_rule.sum-b-space» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact929 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact405 («conditional_rule.sum-c-space» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact930 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact703 («conditional_rule.sum-core-compact» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact931 : CompactSpace (sp18) :=
  propLogic87 _ _ _ Shared00.fact409 Shared03.fact691 («conditional_rule.sum-compact» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact932 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact404 («conditional_rule.sum-locally-compact» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact933 : ¬(PrespectralSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact399 («conditional_rule.sum-compact-open-basis» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact408 («conditional_rule.sum-coherent» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact425 («conditional_rule.sum-noetherian» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic22 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact937 : ¬(Finite (sp18)) :=
  propLogic22 _ _ _ Shared00.fact423 («conditional_rule.sum-finite» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact938 : Countable (sp18) :=
  propLogic87 _ _ _ Shared00.fact415 Shared03.fact681 («conditional_rule.sum-countable» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact939 : ¬(FirstCountableTopology (sp18)) :=
  propLogic22 _ _ _ Shared00.fact393 («conditional_rule.sum-first-countable» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact940 : ¬(SecondCountableTopology (sp18)) :=
  propLogic22 _ _ _ Shared00.fact427 («conditional_rule.sum-second-countable» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact941 : BaireSpace (sp18) :=
  propLogic87 _ _ _ Shared00.fact402 Shared03.fact688 («conditional_rule.sum-baire» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact942 : T0Space (sp18) :=
  propLogic87 _ _ _ Shared00.fact432 Shared03.fact717 («conditional_rule.sum-t0» (X := (sp36)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact943 : T1Space TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact944 : TopologyByExample.TDSpace TopologyByExample.ColumnLimitGrid :=
  propLogic7 _ _ fact943 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact945 : TopologyByExample.TDSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact25 fact944 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact946 : T1Space (sp27) :=
  propLogic83 _ _ _ Shared03.fact15 fact943 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact947 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic28 _ _ _ Shared03.fact20 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact948 : ¬(T2Space (sp27)) :=
  propLogic28 _ _ _ Shared03.fact33 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact949 : TopologyByExample.DSpace TopologyByExample.ColumnLimitGrid :=
  propLogic7 _ _ fact943 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact950 : TopologyByExample.DSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact16 fact949 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact951 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic28 _ _ _ Shared03.fact19 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact952 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic28 _ _ _ Shared03.fact24 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact953 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic28 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact954 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic28 _ _ _ Shared03.fact23 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact955 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic28 _ _ _ Shared03.fact7 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact956 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic28 _ _ _ Shared03.fact6 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact957 : PrespectralSpace TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact958 : LocallyCompactSpace TopologyByExample.ColumnLimitGrid :=
  propLogic5 _ _ fact957 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact959 : TopologyByExample.CoreCompactSpace TopologyByExample.ColumnLimitGrid :=
  propLogic7 _ _ fact958 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact960 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact13 fact959 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact961 : ¬(CompactSpace TopologyByExample.ColumnLimitGrid) := TopologyByExample.ColumnLimitGrid.not_compactSpace
private theorem fact962 : ¬(CompactSpace (sp27)) :=
  propLogic32 _ _ _ fact961 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact963 : LocallyCompactSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact21 fact958 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact964 : PrespectralSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact10 fact957 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact965 : FirstCountableTopology TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact966 : TopologyByExample.ScatteredSpace TopologyByExample.ColumnLimitGrid := TopologyByExample.ColumnLimitGrid.scatteredSpace
private theorem fact967 : BaireSpace TopologyByExample.ColumnLimitGrid :=
  propLogic7 _ _ fact966 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact968 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ColumnLimitGrid) := TopologyByExample.ColumnLimitGrid.not_uniqueSequentialLimitsSpace
private theorem fact969 : ¬(TopologyByExample.KCSpace TopologyByExample.ColumnLimitGrid) :=
  propLogic3 _ _ fact968 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact970 : ¬(T2Space TopologyByExample.ColumnLimitGrid) :=
  propLogic1 _ _ fact969 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact971 : ¬(TopologyByExample.CoherentSpace TopologyByExample.ColumnLimitGrid) :=
  propLogic125 _ _ _ _ _ fact943 fact965 fact967 fact970 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact972 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic32 _ _ _ fact971 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic28 _ _ _ Shared03.fact22 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic28 _ _ _ Shared03.fact35 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact975 : ¬(Finite (sp27)) :=
  propLogic28 _ _ _ Shared03.fact17 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact976 : Countable TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact977 : Countable (sp27) :=
  propLogic83 _ _ _ Shared03.fact4 fact976 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact978 : ¬(FirstCountableTopology (sp27)) :=
  propLogic28 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact979 : ¬(SecondCountableTopology (sp27)) :=
  propLogic28 _ _ _ Shared03.fact5 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact980 : BaireSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact8 fact967 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact981 : T0Space TopologyByExample.ColumnLimitGrid :=
  propLogic7 _ _ fact943 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact982 : T0Space (sp27) :=
  propLogic83 _ _ _ Shared03.fact27 fact981 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact983 : TopologyByExample.TDSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact116 Shared02.fact415 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (ℕ)))
private theorem fact984 : T1Space (sp58) :=
  propLogic83 _ _ _ Shared03.fact77 Shared02.fact407 («conditional_rule.sum-t1» (X := (sp66)) (Y := (ℕ)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact109 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (ℕ)))
private theorem fact986 : ¬(T2Space (sp58)) :=
  propLogic28 _ _ _ Shared03.fact79 («conditional_rule.sum-t2» (X := (sp66)) (Y := (ℕ)))
private theorem fact987 : TopologyByExample.DSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact83 Shared02.fact408 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (ℕ)))
private theorem fact988 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact85 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (ℕ)))
private theorem fact989 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (sp66)) (Y := (ℕ)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic28 _ _ _ Shared03.fact82 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (ℕ)))
private theorem fact991 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact113 («conditional_rule.sum-scott» (X := (sp66)) (Y := (ℕ)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact88 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (ℕ)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact87 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (ℕ)))
private theorem fact994 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact97 Shared02.fact403 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (ℕ)))
private theorem fact995 : ¬(CompactSpace (sp58)) :=
  propLogic32 _ _ _ Shared02.fact399 («conditional_rule.sum-compact» (X := (sp66)) (Y := (ℕ)))
private theorem fact996 : LocallyCompactSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact111 Shared02.fact401 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (ℕ)))
private theorem fact997 : PrespectralSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact95 Shared02.fact402 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (ℕ)))
private theorem fact998 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact91 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (ℕ)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact112 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (ℕ)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact120 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (ℕ)))
private theorem fact1001 : ¬(Finite (sp58)) :=
  propLogic28 _ _ _ Shared03.fact106 («conditional_rule.sum-finite» (X := (sp66)) (Y := (ℕ)))
private theorem fact1002 : ¬(Countable (sp58)) :=
  propLogic28 _ _ _ Shared03.fact104 («conditional_rule.sum-countable» (X := (sp66)) (Y := (ℕ)))
private theorem fact1003 : FirstCountableTopology (sp58) :=
  propLogic83 _ _ _ Shared03.fact108 Shared02.fact410 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (ℕ)))
private theorem fact1004 : ¬(SecondCountableTopology (sp58)) :=
  propLogic28 _ _ _ Shared03.fact115 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (ℕ)))
private theorem fact1005 : BaireSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact89 Shared02.fact393 («conditional_rule.sum-baire» (X := (sp66)) (Y := (ℕ)))
private theorem fact1006 : T0Space (sp58) :=
  propLogic83 _ _ _ Shared03.fact118 Shared02.fact414 («conditional_rule.sum-t0» (X := (sp66)) (Y := (ℕ)))
private theorem fact1007 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic3 _ _ Shared01.fact512 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp57)))
private theorem fact1008 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic54 _ _ _ _ Shared01.fact526 Shared01.fact532 Shared01.fact512 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (sp57)))
private theorem fact1009 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic3 _ _ Shared01.fact515 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp57)))
private theorem fact1010 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic3 _ _ Shared01.fact512 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp57)))
private theorem fact1011 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic1 _ _ Shared01.fact520 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp57)))
private theorem fact1012 : ¬(TotallySeparatedSpace (sp57)) :=
  propLogic1 _ _ Shared01.fact543 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp57)))
private theorem fact1013 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic38 _ _ _ Shared01.fact541 fact1012 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp57)))
private theorem fact1014 : ¬(Finite (sp57)) :=
  propLogic19 _ _ Shared02.fact307 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1015 : TopologyByExample.TDSpace (sp59) :=
  propLogic83 _ _ _ Shared02.fact316 Shared03.fact1169 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1016 : T1Space (sp59) :=
  propLogic83 _ _ _ Shared02.fact288 Shared03.fact1148 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1018 : ¬(T2Space (sp59)) :=
  propLogic28 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1019 : TopologyByExample.DSpace (sp59) :=
  propLogic83 _ _ _ Shared02.fact303 Shared03.fact1149 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1021 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic28 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic83 _ _ _ Shared02.fact302 Shared03.fact1143 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1027 : ¬(CompactSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1028 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1029 : ¬(PrespectralSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1030 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1033 : ¬(Finite (sp59)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1034 : ¬(Countable (sp59)) :=
  propLogic32 _ _ _ Shared03.fact1145 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1035 : FirstCountableTopology (sp59) :=
  propLogic83 _ _ _ Shared02.fact309 Shared03.fact1153 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1036 : ¬(SecondCountableTopology (sp59)) :=
  propLogic32 _ _ _ Shared03.fact1162 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1037 : ¬(BaireSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1038 : T0Space (sp59) :=
  propLogic83 _ _ _ Shared02.fact317 Shared03.fact1168 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1039 : TopologyByExample.TDSpace (sp40) :=
  propLogic6 _ _ fact1015 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1040 : Nonempty TopologyByExample.CodedCylinderSpace.Point := by
  have h2126 : Nonempty TopologyByExample.CodedCylinderSpace.Point := inferInstance
  exact h2126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1041 : Nonempty (sp59) := by
  have h2127 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition1040
  let : Nonempty TopologyByExample.CodedCylinderSpace.Point := h2127
  have h2125 : Nonempty (sp59) := inferInstance
  exact h2125
private theorem fact1042 : ¬(T1Space (sp40)) :=
  have _h2128 : Nonempty (sp59) := condition1041
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1043 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2131 : Nonempty (sp59) := condition1041
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1044 : ¬(T2Space (sp40)) :=
  have _h2134 : Nonempty (sp59) := condition1041
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1045 : TopologyByExample.DSpace (sp40) :=
  propLogic6 _ _ fact1019 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1046 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic19 _ _ fact1020 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1047 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic19 _ _ fact1021 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1048 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic19 _ _ fact1022 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1049 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic19 _ _ fact1023 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1050 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic19 _ _ fact1024 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1051 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic19 _ _ fact1025 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1052 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic6 _ _ fact1026 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1053 : CompactSpace (sp40) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1054 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic19 _ _ fact1028 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1055 : ¬(PrespectralSpace (sp40)) :=
  propLogic19 _ _ fact1029 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1056 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic19 _ _ fact1030 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic19 _ _ fact1031 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2163 : Nonempty (sp59) := condition1041
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1059 : ¬(Finite (sp40)) :=
  propLogic19 _ _ fact1033 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1060 : ¬(Countable (sp40)) :=
  propLogic19 _ _ fact1034 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1061 : FirstCountableTopology (sp40) :=
  propLogic6 _ _ fact1035 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1062 : ¬(SecondCountableTopology (sp40)) :=
  propLogic19 _ _ fact1036 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1063 : ¬(BaireSpace (sp40)) :=
  propLogic19 _ _ fact1037 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1064 : T0Space (sp40) :=
  propLogic6 _ _ fact1038 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1065 : TopologyByExample.TDSpace (sp39) :=
  propLogic83 _ _ _ Shared01.fact64 Shared03.fact1169 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1066 : ¬(T1Space (sp39)) :=
  propLogic28 _ _ _ Shared01.fact67 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1067 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact54 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1068 : ¬(T2Space (sp39)) :=
  propLogic28 _ _ _ Shared01.fact68 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1069 : TopologyByExample.DSpace (sp39) :=
  propLogic83 _ _ _ Shared01.fact47 Shared03.fact1149 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1070 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1071 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact62 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1072 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic28 _ _ _ Shared01.fact29 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1073 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1074 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact33 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1075 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact35 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1076 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic83 _ _ _ Shared01.fact45 Shared03.fact1143 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1077 : ¬(CompactSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact42 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1078 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact55 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1079 : ¬(PrespectralSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact44 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1080 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact40 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact57 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1082 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic28 _ _ _ Shared01.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1083 : ¬(Finite (sp39)) :=
  propLogic28 _ _ _ Shared01.fact49 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1084 : ¬(Countable (sp39)) :=
  propLogic32 _ _ _ Shared03.fact1145 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1085 : FirstCountableTopology (sp39) :=
  propLogic83 _ _ _ Shared01.fact52 Shared03.fact1153 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1086 : ¬(SecondCountableTopology (sp39)) :=
  propLogic32 _ _ _ Shared03.fact1162 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1087 : BaireSpace (sp39) :=
  propLogic83 _ _ _ Shared01.fact34 Shared02.fact1329 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1088 : T0Space (sp39) :=
  propLogic83 _ _ _ Shared01.fact66 Shared03.fact1168 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1089 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact1171 («conditional_rule.sum-t-d» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1090 : ¬(T1Space (sp9)) :=
  propLogic28 _ _ _ Shared00.fact1173 («conditional_rule.sum-t1» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1091 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic32 _ _ _ Shared00.fact382 («conditional_rule.sum-kc-space» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1092 : ¬(T2Space (sp9)) :=
  propLogic32 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1093 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic28 _ _ _ Shared00.fact1168 («conditional_rule.sum-d-space» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1094 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic32 _ _ _ Shared01.fact537 («conditional_rule.sum-well-filtered» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1095 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic32 _ _ _ Shared00.fact385 («conditional_rule.sum-sober» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic32 _ _ _ fact1007 («conditional_rule.sum-alexandrov» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic32 _ _ _ fact1008 («conditional_rule.sum-scott» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic32 _ _ _ fact1009 («conditional_rule.sum-b-space» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic32 _ _ _ fact1010 («conditional_rule.sum-c-space» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1100 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic83 _ _ _ Shared00.fact1165 Shared01.fact524 («conditional_rule.sum-core-compact» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1101 : CompactSpace (sp9) :=
  propLogic83 _ _ _ Shared00.fact1164 Shared01.fact522 («conditional_rule.sum-compact» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1102 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic32 _ _ _ Shared01.fact512 («conditional_rule.sum-locally-compact» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1103 : ¬(PrespectralSpace (sp9)) :=
  propLogic32 _ _ _ Shared01.fact515 («conditional_rule.sum-compact-open-basis» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1104 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic32 _ _ _ Shared01.fact520 («conditional_rule.sum-coherent» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1105 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic32 _ _ _ fact1011 («conditional_rule.sum-noetherian» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1106 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic32 _ _ _ fact1013 («conditional_rule.sum-zero-dimensional» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1107 : ¬(Finite (sp9)) :=
  propLogic32 _ _ _ fact1014 («conditional_rule.sum-finite» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1108 : Countable (sp9) :=
  propLogic83 _ _ _ Shared00.fact1166 Shared01.fact526 («conditional_rule.sum-countable» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1109 : FirstCountableTopology (sp9) :=
  propLogic83 _ _ _ Shared00.fact1169 Shared01.fact532 («conditional_rule.sum-first-countable» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1110 : SecondCountableTopology (sp9) :=
  propLogic83 _ _ _ Shared00.fact1170 Shared00.fact384 («conditional_rule.sum-second-countable» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1111 : ¬(BaireSpace (sp9)) :=
  propLogic32 _ _ _ Shared00.fact366 («conditional_rule.sum-baire» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1112 : T0Space (sp9) :=
  propLogic83 _ _ _ Shared00.fact1172 Shared01.fact541 («conditional_rule.sum-t0» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp57)))
private theorem fact1113 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1653 («conditional_rule.sum-t-d» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1114 : ¬(T1Space (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1658 («conditional_rule.sum-t1» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1115 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1116 : ¬(T2Space (sp14)) :=
  propLogic32 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1117 : TopologyByExample.DSpace (sp14) :=
  propLogic83 _ _ _ Shared00.fact1644 Shared02.fact303 («conditional_rule.sum-d-space» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1118 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1119 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1120 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic32 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1121 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1122 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1123 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1124 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic83 _ _ _ Shared00.fact1638 Shared02.fact302 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1125 : ¬(CompactSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1126 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1127 : ¬(PrespectralSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1128 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1129 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1130 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1131 : ¬(Finite (sp14)) :=
  propLogic32 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1132 : ¬(Countable (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1641 («conditional_rule.sum-countable» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1133 : FirstCountableTopology (sp14) :=
  propLogic83 _ _ _ Shared00.fact1649 Shared02.fact309 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1134 : ¬(SecondCountableTopology (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1651 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1135 : ¬(BaireSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1136 : T0Space (sp14) :=
  propLogic83 _ _ _ Shared00.fact1656 Shared02.fact317 («conditional_rule.sum-t0» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1137 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic32 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1138 : ¬(T1Space (sp21)) :=
  propLogic32 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1139 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic32 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1140 : ¬(T2Space (sp21)) :=
  propLogic32 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1141 : TopologyByExample.DSpace (sp21) :=
  propLogic83 _ _ _ fact1069 Shared03.fact332 («conditional_rule.sum-d-space» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1142 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic28 _ _ _ fact1070 («conditional_rule.sum-well-filtered» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1143 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic28 _ _ _ fact1071 («conditional_rule.sum-sober» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1144 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic32 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic28 _ _ _ fact1073 («conditional_rule.sum-scott» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1146 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic28 _ _ _ fact1074 («conditional_rule.sum-b-space» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1147 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic28 _ _ _ fact1075 («conditional_rule.sum-c-space» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1148 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic83 _ _ _ fact1076 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1149 : ¬(CompactSpace (sp21)) :=
  propLogic28 _ _ _ fact1077 («conditional_rule.sum-compact» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1150 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic28 _ _ _ fact1078 («conditional_rule.sum-locally-compact» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1151 : ¬(PrespectralSpace (sp21)) :=
  propLogic28 _ _ _ fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1152 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic28 _ _ _ fact1080 («conditional_rule.sum-coherent» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1153 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic28 _ _ _ fact1081 («conditional_rule.sum-noetherian» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1154 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic32 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1155 : ¬(Finite (sp21)) :=
  propLogic32 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1156 : ¬(Countable (sp21)) :=
  propLogic28 _ _ _ fact1084 («conditional_rule.sum-countable» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1157 : FirstCountableTopology (sp21) :=
  propLogic83 _ _ _ fact1085 Shared03.fact340 («conditional_rule.sum-first-countable» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1158 : ¬(SecondCountableTopology (sp21)) :=
  propLogic28 _ _ _ fact1086 («conditional_rule.sum-second-countable» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1159 : BaireSpace (sp21) :=
  propLogic83 _ _ _ fact1087 Shared03.fact1394 («conditional_rule.sum-baire» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1160 : T0Space (sp21) :=
  propLogic83 _ _ _ fact1088 Shared03.fact363 («conditional_rule.sum-t0» (X := (sp39)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1161 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic28 _ _ _ Shared03.fact361 («conditional_rule.sum-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1162 : ¬(T1Space (sp20)) :=
  propLogic28 _ _ _ Shared01.fact1467 («conditional_rule.sum-t1» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1163 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1164 : ¬(T2Space (sp20)) :=
  propLogic32 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1165 : TopologyByExample.DSpace (sp20) :=
  propLogic83 _ _ _ Shared03.fact334 Shared02.fact303 («conditional_rule.sum-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1166 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1167 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1168 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic32 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1169 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1170 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1171 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1172 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic83 _ _ _ Shared03.fact326 Shared02.fact302 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1173 : ¬(CompactSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1174 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1175 : ¬(PrespectralSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1176 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1177 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1178 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1179 : ¬(Finite (sp20)) :=
  propLogic32 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1180 : ¬(Countable (sp20)) :=
  propLogic28 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1181 : FirstCountableTopology (sp20) :=
  propLogic83 _ _ _ Shared03.fact342 Shared02.fact309 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1182 : SecondCountableTopology (sp20) :=
  propLogic83 _ _ _ Shared03.fact351 Shared02.fact308 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1183 : ¬(BaireSpace (sp20)) :=
  propLogic32 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1184 : T0Space (sp20) :=
  propLogic83 _ _ _ Shared03.fact365 Shared02.fact317 («conditional_rule.sum-t0» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp67))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1185 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic32 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1186 : ¬(T1Space (sp50)) :=
  propLogic32 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1188 : ¬(T2Space (sp50)) :=
  propLogic28 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1189 : TopologyByExample.DSpace (sp50) :=
  propLogic83 _ _ _ Shared02.fact303 Shared03.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1190 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1191 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1192 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic28 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1193 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1194 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1195 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1196 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic83 _ _ _ Shared02.fact302 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1197 : ¬(CompactSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1198 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1199 : ¬(PrespectralSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1200 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1201 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1202 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1203 : ¬(Finite (sp50)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1204 : Countable (sp50) :=
  propLogic83 _ _ _ Shared02.fact295 Shared03.fact338 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1205 : FirstCountableTopology (sp50) :=
  propLogic83 _ _ _ Shared02.fact309 Shared03.fact340 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1206 : SecondCountableTopology (sp50) :=
  propLogic83 _ _ _ Shared02.fact308 Shared03.fact339 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1207 : ¬(BaireSpace (sp50)) :=
  propLogic28 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1208 : T0Space (sp50) :=
  propLogic83 _ _ _ Shared02.fact317 Shared03.fact363 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1209 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic32 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1210 : ¬(T1Space (sp33)) :=
  propLogic28 _ _ _ Shared01.fact67 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact54 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1212 : ¬(T2Space (sp33)) :=
  propLogic28 _ _ _ Shared01.fact68 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1213 : TopologyByExample.DSpace (sp33) :=
  propLogic83 _ _ _ Shared01.fact47 Shared03.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1214 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1215 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact62 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1216 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic28 _ _ _ Shared01.fact29 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1217 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1218 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact33 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1219 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact35 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1220 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic83 _ _ _ Shared01.fact45 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1221 : ¬(CompactSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact42 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1222 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact55 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1223 : ¬(PrespectralSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact44 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1224 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact40 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact57 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1227 : ¬(Finite (sp33)) :=
  propLogic28 _ _ _ Shared01.fact49 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1228 : Countable (sp33) :=
  propLogic83 _ _ _ Shared01.fact46 Shared03.fact338 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1229 : FirstCountableTopology (sp33) :=
  propLogic83 _ _ _ Shared01.fact52 Shared03.fact340 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1230 : SecondCountableTopology (sp33) :=
  propLogic83 _ _ _ Shared01.fact60 Shared03.fact339 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1231 : BaireSpace (sp33) :=
  propLogic83 _ _ _ Shared01.fact34 Shared03.fact1394 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1232 : T0Space (sp33) :=
  propLogic83 _ _ _ Shared01.fact66 Shared03.fact363 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1233 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1234 : ¬(T1Space (sp24)) :=
  propLogic17 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1235 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1236 : ¬(T2Space (sp24)) :=
  propLogic17 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1237 : TopologyByExample.DSpace (sp24) :=
  propLogic87 _ _ _ fact1045 Shared03.fact332 («conditional_rule.sum-d-space» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1238 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic22 _ _ _ fact1046 («conditional_rule.sum-well-filtered» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1239 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic22 _ _ _ fact1047 («conditional_rule.sum-sober» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1240 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic17 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic22 _ _ _ fact1049 («conditional_rule.sum-scott» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic22 _ _ _ fact1050 («conditional_rule.sum-b-space» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic22 _ _ _ fact1051 («conditional_rule.sum-c-space» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1244 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic87 _ _ _ fact1052 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1245 : CompactSpace (sp24) :=
  propLogic87 _ _ _ fact1053 Shared03.fact394 («conditional_rule.sum-compact» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1246 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic22 _ _ _ fact1054 («conditional_rule.sum-locally-compact» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1247 : ¬(PrespectralSpace (sp24)) :=
  propLogic22 _ _ _ fact1055 («conditional_rule.sum-compact-open-basis» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1248 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic22 _ _ _ fact1056 («conditional_rule.sum-coherent» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1249 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic22 _ _ _ fact1057 («conditional_rule.sum-noetherian» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1250 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1251 : ¬(Finite (sp24)) :=
  propLogic17 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1252 : ¬(Countable (sp24)) :=
  propLogic22 _ _ _ fact1060 («conditional_rule.sum-countable» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1253 : FirstCountableTopology (sp24) :=
  propLogic87 _ _ _ fact1061 Shared03.fact340 («conditional_rule.sum-first-countable» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1254 : ¬(SecondCountableTopology (sp24)) :=
  propLogic22 _ _ _ fact1062 («conditional_rule.sum-second-countable» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1255 : ¬(BaireSpace (sp24)) :=
  propLogic22 _ _ _ fact1063 («conditional_rule.sum-baire» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1256 : T0Space (sp24) :=
  propLogic87 _ _ _ fact1064 Shared03.fact363 («conditional_rule.sum-t0» (X := (sp40)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1257 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic28 _ _ _ Shared02.fact1610 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1258 : ¬(T1Space (sp11)) :=
  propLogic28 _ _ _ Shared02.fact1614 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic32 _ _ _ Shared00.fact382 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1260 : ¬(T2Space (sp11)) :=
  propLogic32 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1261 : TopologyByExample.DSpace (sp11) :=
  propLogic83 _ _ _ Shared02.fact1597 Shared00.fact378 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1262 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic32 _ _ _ Shared01.fact537 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1263 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic32 _ _ _ Shared00.fact385 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic32 _ _ _ fact1007 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic32 _ _ _ fact1008 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic32 _ _ _ fact1009 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic32 _ _ _ fact1010 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1268 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic83 _ _ _ Shared02.fact1594 Shared01.fact524 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1269 : CompactSpace (sp11) :=
  propLogic83 _ _ _ Shared02.fact1591 Shared01.fact522 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1270 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic32 _ _ _ Shared01.fact512 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1271 : ¬(PrespectralSpace (sp11)) :=
  propLogic32 _ _ _ Shared01.fact515 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1272 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic32 _ _ _ Shared01.fact520 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic32 _ _ _ fact1011 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1274 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic32 _ _ _ fact1013 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1275 : ¬(Finite (sp11)) :=
  propLogic32 _ _ _ fact1014 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1276 : ¬(Countable (sp11)) :=
  propLogic28 _ _ _ Shared02.fact1595 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1277 : FirstCountableTopology (sp11) :=
  propLogic83 _ _ _ Shared02.fact1601 Shared01.fact532 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1278 : SecondCountableTopology (sp11) :=
  propLogic83 _ _ _ Shared02.fact1606 Shared00.fact384 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1279 : ¬(BaireSpace (sp11)) :=
  propLogic32 _ _ _ Shared00.fact366 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1280 : T0Space (sp11) :=
  propLogic83 _ _ _ Shared02.fact1612 Shared01.fact541 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) ⊕ (sp67))) (Y := (sp57)))
private theorem fact1281 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic17 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1282 : ¬(T1Space (sp35)) :=
  propLogic17 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1283 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic17 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1284 : ¬(T2Space (sp35)) :=
  propLogic17 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1285 : TopologyByExample.DSpace (sp35) :=
  propLogic87 _ _ _ Shared02.fact745 Shared03.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1286 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact754 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1287 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact751 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1288 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic17 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1289 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact749 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1290 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact737 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1291 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact739 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1292 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic87 _ _ _ Shared02.fact743 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1293 : CompactSpace (sp35) :=
  propLogic87 _ _ _ Shared02.fact741 Shared03.fact394 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1294 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact747 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1295 : ¬(PrespectralSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact742 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1296 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact740 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1297 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact748 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1298 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic17 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1299 : ¬(Finite (sp35)) :=
  propLogic17 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1300 : Countable (sp35) :=
  propLogic87 _ _ _ Shared02.fact744 Shared03.fact338 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1301 : FirstCountableTopology (sp35) :=
  propLogic87 _ _ _ Shared02.fact746 Shared03.fact340 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1302 : SecondCountableTopology (sp35) :=
  propLogic87 _ _ _ Shared02.fact750 Shared03.fact339 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1303 : ¬(BaireSpace (sp35)) :=
  propLogic22 _ _ _ Shared02.fact738 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1304 : T0Space (sp35) :=
  propLogic87 _ _ _ Shared02.fact753 Shared03.fact363 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1305 : TopologyByExample.TDSpace (sp22) :=
  propLogic83 _ _ _ Shared02.fact1449 Shared02.fact316 («conditional_rule.sum-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1306 : ¬(T1Space (sp22)) :=
  propLogic28 _ _ _ Shared02.fact1451 («conditional_rule.sum-t1» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1307 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1308 : ¬(T2Space (sp22)) :=
  propLogic32 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1309 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic28 _ _ _ Shared02.fact1446 («conditional_rule.sum-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1310 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1311 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1312 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic32 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1313 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1314 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1315 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1316 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic83 _ _ _ Shared02.fact1444 Shared02.fact302 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1317 : ¬(CompactSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1318 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1319 : ¬(PrespectralSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1320 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1321 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1322 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1323 : ¬(Finite (sp22)) :=
  propLogic32 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1324 : ¬(Countable (sp22)) :=
  propLogic28 _ _ _ Shared02.fact1445 («conditional_rule.sum-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1325 : FirstCountableTopology (sp22) :=
  propLogic83 _ _ _ Shared02.fact1447 Shared02.fact309 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1326 : ¬(SecondCountableTopology (sp22)) :=
  propLogic28 _ _ _ Shared02.fact1448 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1327 : ¬(BaireSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1328 : T0Space (sp22) :=
  propLogic83 _ _ _ Shared02.fact1450 Shared02.fact317 («conditional_rule.sum-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1329 : TopologyByExample.TDSpace (sp15) :=
  propLogic83 _ _ _ fact1065 Shared02.fact954 («conditional_rule.sum-t-d» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1330 : ¬(T1Space (sp15)) :=
  propLogic32 _ _ _ Shared03.fact888 («conditional_rule.sum-t1» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1331 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic32 _ _ _ Shared03.fact878 («conditional_rule.sum-kc-space» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1332 : ¬(T2Space (sp15)) :=
  propLogic32 _ _ _ Shared03.fact890 («conditional_rule.sum-t2» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1333 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic32 _ _ _ Shared03.fact869 («conditional_rule.sum-d-space» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1334 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic32 _ _ _ Shared03.fact877 («conditional_rule.sum-well-filtered» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1335 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic32 _ _ _ Shared03.fact884 («conditional_rule.sum-sober» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1336 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ _ fact1072 («conditional_rule.sum-alexandrov» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1337 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic32 _ _ _ Shared03.fact871 («conditional_rule.sum-scott» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1338 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic28 _ _ _ fact1074 («conditional_rule.sum-b-space» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1339 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ _ fact1075 («conditional_rule.sum-c-space» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1340 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic83 _ _ _ fact1076 Shared03.fact864 («conditional_rule.sum-core-compact» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1341 : ¬(CompactSpace (sp15)) :=
  propLogic28 _ _ _ fact1077 («conditional_rule.sum-compact» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1342 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic28 _ _ _ fact1078 («conditional_rule.sum-locally-compact» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1343 : ¬(PrespectralSpace (sp15)) :=
  propLogic28 _ _ _ fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1344 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic28 _ _ _ fact1080 («conditional_rule.sum-coherent» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1345 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic28 _ _ _ fact1081 («conditional_rule.sum-noetherian» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1346 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic32 _ _ _ Shared03.fact895 («conditional_rule.sum-zero-dimensional» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1347 : ¬(Finite (sp15)) :=
  propLogic32 _ _ _ Shared03.fact872 («conditional_rule.sum-finite» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1348 : ¬(Countable (sp15)) :=
  propLogic32 _ _ _ Shared03.fact867 («conditional_rule.sum-countable» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1349 : FirstCountableTopology (sp15) :=
  propLogic83 _ _ _ fact1085 Shared03.fact874 («conditional_rule.sum-first-countable» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1350 : ¬(SecondCountableTopology (sp15)) :=
  propLogic32 _ _ _ Shared03.fact882 («conditional_rule.sum-second-countable» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1351 : BaireSpace (sp15) :=
  propLogic83 _ _ _ fact1087 Shared03.fact849 («conditional_rule.sum-baire» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1352 : T0Space (sp15) :=
  propLogic83 _ _ _ fact1088 Shared03.fact876 («conditional_rule.sum-t0» (X := (sp39)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1353 : TopologyByExample.TDSpace (sp31) :=
  propLogic83 _ _ _ Shared03.fact253 Shared02.fact316 («conditional_rule.sum-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1354 : ¬(T1Space (sp31)) :=
  propLogic28 _ _ _ Shared03.fact1076 («conditional_rule.sum-t1» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1355 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1356 : ¬(T2Space (sp31)) :=
  propLogic32 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1357 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1358 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1359 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1360 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic32 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1361 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1362 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1363 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1364 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic83 _ _ _ Shared03.fact216 Shared02.fact302 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1365 : ¬(CompactSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1366 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1367 : ¬(PrespectralSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1368 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1369 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1370 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1371 : ¬(Finite (sp31)) :=
  propLogic32 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1372 : ¬(Countable (sp31)) :=
  propLogic28 _ _ _ Shared03.fact222 («conditional_rule.sum-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1373 : FirstCountableTopology (sp31) :=
  propLogic83 _ _ _ Shared03.fact233 Shared02.fact309 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1374 : SecondCountableTopology (sp31) :=
  propLogic83 _ _ _ Shared03.fact245 Shared02.fact308 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1375 : ¬(BaireSpace (sp31)) :=
  propLogic32 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1376 : T0Space (sp31) :=
  propLogic83 _ _ _ Shared03.fact256 Shared02.fact317 («conditional_rule.sum-t0» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1377 : TopologyByExample.TDSpace (sp53) :=
  propLogic83 _ _ _ Shared02.fact316 Shared03.fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1378 : ¬(T1Space (sp53)) :=
  propLogic32 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1379 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1380 : ¬(T2Space (sp53)) :=
  propLogic28 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1381 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic32 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1382 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1383 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1384 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic28 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1385 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1386 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1387 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1388 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic83 _ _ _ Shared02.fact302 Shared03.fact215 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1389 : ¬(CompactSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1390 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1391 : ¬(PrespectralSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1392 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1393 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1394 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1395 : ¬(Finite (sp53)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1396 : Countable (sp53) :=
  propLogic83 _ _ _ Shared02.fact295 Shared03.fact243 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1397 : FirstCountableTopology (sp53) :=
  propLogic83 _ _ _ Shared02.fact309 Shared03.fact232 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1398 : SecondCountableTopology (sp53) :=
  propLogic83 _ _ _ Shared02.fact308 Shared03.fact244 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1399 : ¬(BaireSpace (sp53)) :=
  propLogic28 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1400 : T0Space (sp53) :=
  propLogic83 _ _ _ Shared02.fact317 Shared03.fact247 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1401 : TopologyByExample.TDSpace (sp32) :=
  propLogic83 _ _ _ Shared01.fact64 Shared03.fact647 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1402 : ¬(T1Space (sp32)) :=
  propLogic28 _ _ _ Shared01.fact67 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1403 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact54 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1404 : ¬(T2Space (sp32)) :=
  propLogic28 _ _ _ Shared01.fact68 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1405 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic32 _ _ _ Shared03.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1406 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1407 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact62 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1408 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic28 _ _ _ Shared01.fact29 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1409 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1410 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact33 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1411 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact35 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1412 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic83 _ _ _ Shared01.fact45 Shared03.fact636 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1413 : ¬(CompactSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact42 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1414 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact55 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1415 : ¬(PrespectralSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact44 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1416 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact40 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1417 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact57 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1418 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1419 : ¬(Finite (sp32)) :=
  propLogic28 _ _ _ Shared01.fact49 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1420 : Countable (sp32) :=
  propLogic83 _ _ _ Shared01.fact46 Shared03.fact637 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1421 : FirstCountableTopology (sp32) :=
  propLogic83 _ _ _ Shared01.fact52 Shared03.fact640 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1422 : SecondCountableTopology (sp32) :=
  propLogic83 _ _ _ Shared01.fact60 Shared03.fact643 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1423 : BaireSpace (sp32) :=
  propLogic83 _ _ _ Shared01.fact34 Shared03.fact629 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1424 : T0Space (sp32) :=
  propLogic83 _ _ _ Shared01.fact66 Shared03.fact644 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1425 : TopologyByExample.TDSpace (sp4) :=
  propLogic83 _ _ _ Shared01.fact1446 Shared00.fact386 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1426 : ¬(T1Space (sp4)) :=
  propLogic28 _ _ _ Shared01.fact1448 («conditional_rule.sum-t1» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1427 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic32 _ _ _ Shared00.fact382 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1428 : ¬(T2Space (sp4)) :=
  propLogic32 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1429 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact1443 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1430 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic32 _ _ _ Shared01.fact537 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1431 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic32 _ _ _ Shared00.fact385 («conditional_rule.sum-sober» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1432 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic32 _ _ _ fact1007 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1433 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic32 _ _ _ fact1008 («conditional_rule.sum-scott» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1434 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic32 _ _ _ fact1009 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1435 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic32 _ _ _ fact1010 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1436 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic83 _ _ _ Shared01.fact1441 Shared01.fact524 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1437 : CompactSpace (sp4) :=
  propLogic83 _ _ _ Shared01.fact1440 Shared01.fact522 («conditional_rule.sum-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1438 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic32 _ _ _ Shared01.fact512 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1439 : ¬(PrespectralSpace (sp4)) :=
  propLogic32 _ _ _ Shared01.fact515 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1440 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic32 _ _ _ Shared01.fact520 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1441 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic32 _ _ _ fact1011 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic32 _ _ _ fact1013 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1443 : ¬(Finite (sp4)) :=
  propLogic32 _ _ _ fact1014 («conditional_rule.sum-finite» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1444 : ¬(Countable (sp4)) :=
  propLogic28 _ _ _ Shared01.fact1442 («conditional_rule.sum-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1445 : FirstCountableTopology (sp4) :=
  propLogic83 _ _ _ Shared01.fact1444 Shared01.fact532 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1446 : ¬(SecondCountableTopology (sp4)) :=
  propLogic28 _ _ _ Shared01.fact1445 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1447 : ¬(BaireSpace (sp4)) :=
  propLogic32 _ _ _ Shared00.fact366 («conditional_rule.sum-baire» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1448 : T0Space (sp4) :=
  propLogic83 _ _ _ Shared01.fact1447 Shared01.fact541 («conditional_rule.sum-t0» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp57)))
private theorem fact1449 : TopologyByExample.TDSpace (sp23) :=
  propLogic83 _ _ _ Shared02.fact1259 Shared00.fact386 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1450 : ¬(T1Space (sp23)) :=
  propLogic28 _ _ _ Shared02.fact1261 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1451 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic32 _ _ _ Shared00.fact382 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1452 : ¬(T2Space (sp23)) :=
  propLogic32 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1453 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic28 _ _ _ Shared02.fact1248 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1454 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic32 _ _ _ Shared01.fact537 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1455 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic32 _ _ _ Shared00.fact385 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1456 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic32 _ _ _ fact1007 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1457 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic32 _ _ _ fact1008 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1458 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic32 _ _ _ fact1009 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1459 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic32 _ _ _ fact1010 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1460 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic83 _ _ _ Shared02.fact1242 Shared01.fact524 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1461 : CompactSpace (sp23) :=
  propLogic83 _ _ _ Shared02.fact1240 Shared01.fact522 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1462 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic32 _ _ _ Shared01.fact512 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1463 : ¬(PrespectralSpace (sp23)) :=
  propLogic32 _ _ _ Shared01.fact515 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1464 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic32 _ _ _ Shared01.fact520 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1465 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic32 _ _ _ fact1011 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1466 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic32 _ _ _ fact1013 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1467 : ¬(Finite (sp23)) :=
  propLogic32 _ _ _ fact1014 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1468 : ¬(Countable (sp23)) :=
  propLogic28 _ _ _ Shared02.fact1247 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1469 : FirstCountableTopology (sp23) :=
  propLogic83 _ _ _ Shared02.fact1250 Shared01.fact532 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1470 : SecondCountableTopology (sp23) :=
  propLogic83 _ _ _ Shared02.fact1257 Shared00.fact384 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1471 : ¬(BaireSpace (sp23)) :=
  propLogic32 _ _ _ Shared00.fact366 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1472 : T0Space (sp23) :=
  propLogic83 _ _ _ Shared02.fact1260 Shared01.fact541 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp57)))
private theorem fact1473 : TopologyByExample.TDSpace (sp38) :=
  propLogic87 _ _ _ Shared02.fact752 Shared03.fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1474 : ¬(T1Space (sp38)) :=
  propLogic17 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1475 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic17 _ _ _ Shared02.fact1111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1476 : ¬(T2Space (sp38)) :=
  propLogic17 _ _ _ Shared02.fact1127 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1477 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1478 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1479 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1480 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic22 _ _ _ Shared02.fact736 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1481 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact749 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1482 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact737 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1483 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact739 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1484 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic87 _ _ _ Shared02.fact743 Shared03.fact215 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1485 : CompactSpace (sp38) :=
  propLogic87 _ _ _ Shared02.fact741 Shared03.fact397 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1486 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact747 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1487 : ¬(PrespectralSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact742 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1488 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact740 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1489 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact748 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1490 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic17 _ _ _ Shared02.fact1131 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1491 : ¬(Finite (sp38)) :=
  propLogic17 _ _ _ Shared02.fact1108 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1492 : Countable (sp38) :=
  propLogic87 _ _ _ Shared02.fact744 Shared03.fact243 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1493 : FirstCountableTopology (sp38) :=
  propLogic87 _ _ _ Shared02.fact746 Shared03.fact232 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1494 : SecondCountableTopology (sp38) :=
  propLogic87 _ _ _ Shared02.fact750 Shared03.fact244 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1495 : ¬(BaireSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1496 : T0Space (sp38) :=
  propLogic87 _ _ _ Shared02.fact753 Shared03.fact247 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1497 : TopologyByExample.TDSpace (sp25) :=
  propLogic83 _ _ _ fact1015 Shared02.fact481 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1498 : ¬(T1Space (sp25)) :=
  propLogic32 _ _ _ Shared02.fact487 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1499 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact463 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1500 : ¬(T2Space (sp25)) :=
  propLogic32 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1501 : TopologyByExample.DSpace (sp25) :=
  propLogic83 _ _ _ fact1019 Shared02.fact449 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1502 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic28 _ _ _ fact1020 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1503 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic28 _ _ _ fact1021 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1504 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic28 _ _ _ fact1022 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1505 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic28 _ _ _ fact1023 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1506 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic28 _ _ _ fact1024 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1507 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic28 _ _ _ fact1025 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1508 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic83 _ _ _ fact1026 Shared02.fact446 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1509 : ¬(CompactSpace (sp25)) :=
  propLogic28 _ _ _ fact1027 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1510 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic28 _ _ _ fact1028 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1511 : ¬(PrespectralSpace (sp25)) :=
  propLogic28 _ _ _ fact1029 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1512 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic28 _ _ _ fact1030 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact450 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1514 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact494 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1515 : ¬(Finite (sp25)) :=
  propLogic32 _ _ _ Shared02.fact451 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1516 : ¬(Countable (sp25)) :=
  propLogic32 _ _ _ Shared02.fact448 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1517 : FirstCountableTopology (sp25) :=
  propLogic83 _ _ _ fact1035 Shared02.fact456 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1518 : ¬(SecondCountableTopology (sp25)) :=
  propLogic32 _ _ _ Shared02.fact470 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1519 : ¬(BaireSpace (sp25)) :=
  propLogic28 _ _ _ fact1037 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1520 : T0Space (sp25) :=
  propLogic83 _ _ _ fact1038 Shared02.fact484 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1521 : TopologyByExample.TDSpace (sp26) :=
  propLogic83 _ _ _ Shared03.fact1641 Shared02.fact316 («conditional_rule.sum-t-d» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1522 : ¬(T1Space (sp26)) :=
  propLogic28 _ _ _ Shared03.fact1647 («conditional_rule.sum-t1» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1524 : ¬(T2Space (sp26)) :=
  propLogic32 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1525 : TopologyByExample.DSpace (sp26) :=
  propLogic83 _ _ _ Shared03.fact1628 Shared02.fact303 («conditional_rule.sum-d-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1526 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic32 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1529 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1530 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1531 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1532 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic83 _ _ _ Shared03.fact1614 Shared02.fact302 («conditional_rule.sum-core-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1533 : ¬(CompactSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1534 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1535 : ¬(PrespectralSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1536 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1538 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1539 : ¬(Finite (sp26)) :=
  propLogic32 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1540 : ¬(Countable (sp26)) :=
  propLogic28 _ _ _ Shared03.fact1621 («conditional_rule.sum-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1541 : FirstCountableTopology (sp26) :=
  propLogic83 _ _ _ Shared03.fact1633 Shared02.fact309 («conditional_rule.sum-first-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1542 : SecondCountableTopology (sp26) :=
  propLogic83 _ _ _ Shared03.fact1636 Shared02.fact308 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1543 : ¬(BaireSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1544 : T0Space (sp26) :=
  propLogic83 _ _ _ Shared03.fact1645 Shared02.fact317 («conditional_rule.sum-t0» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1545 : TopologyByExample.TDSpace (sp45) :=
  propLogic83 _ _ _ Shared01.fact64 Shared03.fact1638 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1546 : ¬(T1Space (sp45)) :=
  propLogic28 _ _ _ Shared01.fact67 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1547 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact54 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1548 : ¬(T2Space (sp45)) :=
  propLogic28 _ _ _ Shared01.fact68 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1549 : TopologyByExample.DSpace (sp45) :=
  propLogic83 _ _ _ Shared01.fact47 Shared03.fact1626 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1550 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1551 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact62 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic28 _ _ _ Shared01.fact29 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1553 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1554 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact33 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1555 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact35 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1556 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic83 _ _ _ Shared01.fact45 Shared03.fact1612 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1557 : ¬(CompactSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact42 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1558 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact55 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1559 : ¬(PrespectralSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact44 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1560 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact40 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1561 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact57 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1562 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic28 _ _ _ Shared01.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1563 : ¬(Finite (sp45)) :=
  propLogic28 _ _ _ Shared01.fact49 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1564 : ¬(Countable (sp45)) :=
  propLogic32 _ _ _ Shared03.fact1620 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1565 : FirstCountableTopology (sp45) :=
  propLogic83 _ _ _ Shared01.fact52 Shared03.fact1631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1566 : SecondCountableTopology (sp45) :=
  propLogic83 _ _ _ Shared01.fact60 Shared03.fact1634 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1567 : BaireSpace (sp45) :=
  propLogic83 _ _ _ Shared01.fact34 Shared00.fact760 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1568 : T0Space (sp45) :=
  propLogic83 _ _ _ Shared01.fact66 Shared03.fact1643 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (ℝ × ℝ)))
private theorem fact1569 : TopologyByExample.TDSpace (sp6) :=
  propLogic31 _ _ _ Shared00.fact386 Shared00.fact1267 («conditional_rule.sum-t-d» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1570 : T1Space (sp6) :=
  propLogic31 _ _ _ Shared01.fact528 Shared00.fact1271 («conditional_rule.sum-t1» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact382 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1572 : ¬(T2Space (sp6)) :=
  propLogic27 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1573 : TopologyByExample.DSpace (sp6) :=
  propLogic31 _ _ _ Shared00.fact378 Shared00.fact1251 («conditional_rule.sum-d-space» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1574 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic27 _ _ _ Shared01.fact537 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1575 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact385 («conditional_rule.sum-sober» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1576 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic27 _ _ _ fact1007 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1577 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic27 _ _ _ fact1008 («conditional_rule.sum-scott» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1578 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic27 _ _ _ fact1009 («conditional_rule.sum-b-space» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic27 _ _ _ fact1010 («conditional_rule.sum-c-space» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1580 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic29 _ _ _ Shared00.fact1243 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1581 : CompactSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact522 Shared00.fact1239 («conditional_rule.sum-compact» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1582 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic27 _ _ _ Shared01.fact512 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1583 : ¬(PrespectralSpace (sp6)) :=
  propLogic27 _ _ _ Shared01.fact515 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1584 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic27 _ _ _ Shared01.fact520 («conditional_rule.sum-coherent» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic27 _ _ _ fact1011 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic27 _ _ _ fact1013 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1587 : ¬(Finite (sp6)) :=
  propLogic27 _ _ _ fact1014 («conditional_rule.sum-finite» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1588 : Countable (sp6) :=
  propLogic31 _ _ _ Shared01.fact526 Shared00.fact1246 («conditional_rule.sum-countable» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1589 : FirstCountableTopology (sp6) :=
  propLogic31 _ _ _ Shared01.fact532 Shared00.fact1254 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1590 : SecondCountableTopology (sp6) :=
  propLogic31 _ _ _ Shared00.fact384 Shared00.fact1261 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1591 : ¬(BaireSpace (sp6)) :=
  propLogic27 _ _ _ Shared00.fact366 («conditional_rule.sum-baire» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1592 : T0Space (sp6) :=
  propLogic31 _ _ _ Shared01.fact541 Shared00.fact1270 («conditional_rule.sum-t0» (X := (sp57)) (Y := ((sp68) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1593 : TopologyByExample.TDSpace (sp71) :=
  propLogic83 _ _ _ Shared02.fact316 Shared03.fact1638 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1594 : T1Space (sp71) :=
  propLogic83 _ _ _ Shared02.fact288 Shared00.fact792 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1596 : ¬(T2Space (sp71)) :=
  propLogic28 _ _ _ Shared02.fact318 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1597 : TopologyByExample.DSpace (sp71) :=
  propLogic83 _ _ _ Shared02.fact303 Shared03.fact1626 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact315 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic28 _ _ _ Shared02.fact291 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact314 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1604 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic83 _ _ _ Shared02.fact302 Shared03.fact1612 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1605 : ¬(CompactSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact305 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1606 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact292 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1607 : ¬(PrespectralSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact306 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1608 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact304 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact313 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact320 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1611 : ¬(Finite (sp71)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1612 : ¬(Countable (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1620 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1613 : FirstCountableTopology (sp71) :=
  propLogic83 _ _ _ Shared02.fact309 Shared03.fact1631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1614 : SecondCountableTopology (sp71) :=
  propLogic83 _ _ _ Shared02.fact308 Shared03.fact1634 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1615 : ¬(BaireSpace (sp71)) :=
  propLogic28 _ _ _ Shared02.fact301 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1616 : T0Space (sp71) :=
  propLogic83 _ _ _ Shared02.fact317 Shared03.fact1643 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1617 : TopologyByExample.TDSpace (sp10) :=
  propLogic83 _ _ _ Shared02.fact1440 Shared00.fact386 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1618 : T1Space (sp10) :=
  propLogic83 _ _ _ Shared02.fact1443 Shared01.fact528 («conditional_rule.sum-t1» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic32 _ _ _ Shared00.fact382 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1620 : ¬(T2Space (sp10)) :=
  propLogic32 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1621 : TopologyByExample.DSpace (sp10) :=
  propLogic83 _ _ _ Shared02.fact1434 Shared00.fact378 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact537 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic32 _ _ _ Shared00.fact385 («conditional_rule.sum-sober» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic32 _ _ _ fact1007 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic32 _ _ _ fact1008 («conditional_rule.sum-scott» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic32 _ _ _ fact1009 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic32 _ _ _ fact1010 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic83 _ _ _ Shared02.fact1428 Shared01.fact524 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1629 : CompactSpace (sp10) :=
  propLogic83 _ _ _ Shared02.fact1422 Shared01.fact522 («conditional_rule.sum-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1630 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact512 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1631 : ¬(PrespectralSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact515 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1632 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact520 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic32 _ _ _ fact1011 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic32 _ _ _ fact1013 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1635 : ¬(Finite (sp10)) :=
  propLogic32 _ _ _ fact1014 («conditional_rule.sum-finite» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1636 : ¬(Countable (sp10)) :=
  propLogic28 _ _ _ Shared02.fact1431 («conditional_rule.sum-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1637 : FirstCountableTopology (sp10) :=
  propLogic83 _ _ _ Shared02.fact1436 Shared01.fact532 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1638 : ¬(SecondCountableTopology (sp10)) :=
  propLogic28 _ _ _ Shared02.fact1438 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1639 : ¬(BaireSpace (sp10)) :=
  propLogic32 _ _ _ Shared00.fact366 («conditional_rule.sum-baire» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
private theorem fact1640 : T0Space (sp10) :=
  propLogic83 _ _ _ Shared02.fact1442 Shared01.fact541 («conditional_rule.sum-t0» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp57)))
-- 10000000000111000000000: sum(telophase, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (14337 : Nat).testBit i.val) :=
  Core.mk_realises 14337 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact23, realises36⟩
-- 10000000000101010000000: sum(plane, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (43009 : Nat).testBit i.val) :=
  Core.mk_realises 43009 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_false fact36) (dec_true fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43009 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact47, realises91⟩
-- 10000000000111110000000: sum(either-or, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (63489 : Nat).testBit i.val) :=
  Core.mk_realises 63489 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63489 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact71, realises115⟩
-- 10000000000111111000000: product(cofinite-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact1004, Shared03.fact1008, Shared03.fact997, Shared03.fact1010, Shared03.fact991, Shared03.fact1011, Shared03.fact1003, Shared03.fact965, Shared03.fact1001, Shared03.fact972, Shared03.fact975, Shared03.fact986, Shared03.fact980, Shared03.fact998, Shared03.fact983, Shared03.fact978, Shared03.fact977, Shared03.fact1014, Shared03.fact994, Shared03.fact990, Shared03.fact995, Shared03.fact1002, Shared03.fact974⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true Shared03.fact1004) (dec_false Shared03.fact1008) (dec_false Shared03.fact997) (dec_false Shared03.fact1010) (dec_false Shared03.fact991) (dec_false Shared03.fact1011) (dec_false Shared03.fact1003) (dec_false Shared03.fact965) (dec_false Shared03.fact1001) (dec_false Shared03.fact972) (dec_false Shared03.fact975) (dec_true Shared03.fact986) (dec_true Shared03.fact980) (dec_true Shared03.fact998) (dec_true Shared03.fact983) (dec_true Shared03.fact978) (dec_true Shared03.fact977) (dec_false Shared03.fact1014) (dec_false Shared03.fact994) (dec_false Shared03.fact990) (dec_false Shared03.fact995) (dec_false Shared03.fact1002) (dec_false Shared03.fact974)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1006, realises123⟩
-- 10001000000111111000000: open-extension(product(cofinite-naturals, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) := ⟨fact73, fact77, fact78, fact79, fact81, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact96, fact98, fact100, fact103, fact104, fact105, fact107, fact109, fact111, fact113, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) = (fun i ↦ (129041 : Nat).testBit i.val) :=
  Core.mk_realises 129041 (dec_true fact73) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_true fact81) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_true fact95) (dec_true fact96) (dec_true fact98) (dec_true fact100) (dec_true fact103) (dec_true fact104) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))), inferInstance, fact117, realises125⟩
-- 11001000000111111000000: product(cofinite-naturals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (T1Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) := ⟨fact72, fact118, fact119, fact120, fact80, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact121, fact97, fact99, fact102, fact101, fact122, fact106, fact108, fact110, fact112, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)) = (fun i ↦ (129043 : Nat).testBit i.val) :=
  Core.mk_realises 129043 (dec_true fact72) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_true fact80) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_true fact94) (dec_true fact121) (dec_true fact97) (dec_true fact99) (dec_true fact102) (dec_true fact101) (dec_false fact122) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (CofiniteTopology ℝ)), inferInstance, fact116, realises126⟩
-- 00001000000111111001110: product(cofinite-naturals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness490 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared03.fact360, Shared03.fact958, Shared03.fact953, Shared03.fact959, Shared03.fact333, Shared03.fact369, Shared03.fact356, Shared03.fact934, Shared03.fact956, Shared03.fact937, Shared03.fact942, Shared03.fact325, Shared03.fact945, Shared03.fact954, Shared03.fact946, Shared03.fact944, Shared03.fact943, Shared03.fact961, Shared03.fact951, Shared03.fact947, Shared03.fact341, Shared03.fact350, Shared03.fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises490 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  Core.mk_realises 3799056 (dec_false Shared03.fact360) (dec_false Shared03.fact958) (dec_false Shared03.fact953) (dec_false Shared03.fact959) (dec_true Shared03.fact333) (dec_false Shared03.fact369) (dec_false Shared03.fact356) (dec_false Shared03.fact934) (dec_false Shared03.fact956) (dec_false Shared03.fact937) (dec_false Shared03.fact942) (dec_true Shared03.fact325) (dec_true Shared03.fact945) (dec_true Shared03.fact954) (dec_true Shared03.fact946) (dec_true Shared03.fact944) (dec_true Shared03.fact943) (dec_false Shared03.fact961) (dec_false Shared03.fact951) (dec_true Shared03.fact947) (dec_true Shared03.fact341) (dec_true Shared03.fact350) (dec_false Shared03.fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow490 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact364, realises490⟩
-- 10001000000111111001110: open-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness491 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := ⟨Shared02.fact789, Shared02.fact791, Shared02.fact782, Shared02.fact792, Shared02.fact776, Shared02.fact793, Shared02.fact787, Shared02.fact758, Shared02.fact785, Shared02.fact763, Shared02.fact770, Shared02.fact774, fact123, Shared02.fact783, Shared02.fact773, Shared02.fact772, fact124, Shared02.fact794, Shared02.fact780, Shared02.fact775, Shared02.fact781, Shared02.fact786, Shared02.fact769⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises491 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  Core.mk_realises 3799057 (dec_true Shared02.fact789) (dec_false Shared02.fact791) (dec_false Shared02.fact782) (dec_false Shared02.fact792) (dec_true Shared02.fact776) (dec_false Shared02.fact793) (dec_false Shared02.fact787) (dec_false Shared02.fact758) (dec_false Shared02.fact785) (dec_false Shared02.fact763) (dec_false Shared02.fact770) (dec_true Shared02.fact774) (dec_true fact123) (dec_true Shared02.fact783) (dec_true Shared02.fact773) (dec_true Shared02.fact772) (dec_true fact124) (dec_false Shared02.fact794) (dec_false Shared02.fact780) (dec_true Shared02.fact775) (dec_true Shared02.fact781) (dec_true Shared02.fact786) (dec_false Shared02.fact769)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow491 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℕ)), inferInstance, Shared02.fact790, realises491⟩
-- 11001000000111111001110: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness492 : (TopologyByExample.TDSpace (CofiniteTopology ℕ)) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ)) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (PrespectralSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) ∧ (Countable (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (SecondCountableTopology (CofiniteTopology ℕ)) ∧ (¬(BaireSpace (CofiniteTopology ℕ))) := ⟨Shared03.fact1639, Shared03.fact36, Shared03.fact952, Shared03.fact38, Shared03.fact331, Shared03.fact44, Shared03.fact353, Shared03.fact933, Shared03.fact955, Shared03.fact936, Shared03.fact935, Shared03.fact60, Shared03.fact54, Shared03.fact59, Shared03.fact57, Shared02.fact771, Shared03.fact56, Shared03.fact960, Shared03.fact950, Shared03.fact62, Shared03.fact51, Shared03.fact50, Shared03.fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises492 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  Core.mk_realises 3799059 (dec_true Shared03.fact1639) (dec_true Shared03.fact36) (dec_false Shared03.fact952) (dec_false Shared03.fact38) (dec_true Shared03.fact331) (dec_false Shared03.fact44) (dec_false Shared03.fact353) (dec_false Shared03.fact933) (dec_false Shared03.fact955) (dec_false Shared03.fact936) (dec_false Shared03.fact935) (dec_true Shared03.fact60) (dec_true Shared03.fact54) (dec_true Shared03.fact59) (dec_true Shared03.fact57) (dec_true Shared02.fact771) (dec_true Shared03.fact56) (dec_false Shared03.fact960) (dec_false Shared03.fact950) (dec_true Shared03.fact62) (dec_true Shared03.fact51) (dec_true Shared03.fact50) (dec_false Shared03.fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow492 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared03.fact72, realises492⟩
-- 10001000000101000000001: closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness529 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared02.fact274, Shared02.fact282, Shared02.fact251, Shared02.fact283, Shared02.fact240, Shared02.fact286, Shared02.fact268, Shared02.fact185, Shared02.fact259, Shared02.fact194, Shared02.fact200, Shared02.fact226, Shared02.fact209, fact126, Shared02.fact212, Shared02.fact206, Shared02.fact255, Shared02.fact287, Shared02.fact244, Shared02.fact231, Shared02.fact248, Shared02.fact263, Shared02.fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises529 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  Core.mk_realises 4204561 (dec_true Shared02.fact274) (dec_false Shared02.fact282) (dec_false Shared02.fact251) (dec_false Shared02.fact283) (dec_true Shared02.fact240) (dec_false Shared02.fact286) (dec_false Shared02.fact268) (dec_false Shared02.fact185) (dec_false Shared02.fact259) (dec_false Shared02.fact194) (dec_false Shared02.fact200) (dec_true Shared02.fact226) (dec_false Shared02.fact209) (dec_true fact126) (dec_false Shared02.fact212) (dec_false Shared02.fact206) (dec_false Shared02.fact255) (dec_false Shared02.fact287) (dec_false Shared02.fact244) (dec_false Shared02.fact231) (dec_false Shared02.fact248) (dec_false Shared02.fact263) (dec_true Shared02.fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow529 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, Shared02.fact281, realises529⟩
-- 11001000000101000000001: sum(plane, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness530 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact273, fact127, fact128, fact129, Shared02.fact239, Shared02.fact285, Shared02.fact267, Shared02.fact184, Shared02.fact258, Shared02.fact193, Shared02.fact199, Shared02.fact225, Shared02.fact208, fact125, Shared02.fact211, Shared02.fact205, Shared02.fact254, fact130, Shared02.fact243, Shared02.fact230, Shared02.fact247, Shared02.fact262, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises530 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  Core.mk_realises 4204563 (dec_true Shared02.fact273) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_true Shared02.fact239) (dec_false Shared02.fact285) (dec_false Shared02.fact267) (dec_false Shared02.fact184) (dec_false Shared02.fact258) (dec_false Shared02.fact193) (dec_false Shared02.fact199) (dec_true Shared02.fact225) (dec_false Shared02.fact208) (dec_true fact125) (dec_false Shared02.fact211) (dec_false Shared02.fact205) (dec_false Shared02.fact254) (dec_false fact130) (dec_false Shared02.fact243) (dec_false Shared02.fact230) (dec_false Shared02.fact247) (dec_false Shared02.fact262) (dec_true fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow530 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared02.fact280, realises530⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact132, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true fact132) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact157, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact181, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact205, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared02.fact1046, Shared02.fact1048, Shared02.fact1043, Shared02.fact1049, Shared02.fact1041, Shared02.fact1050, Shared02.fact1045, fact207, fact208, fact209, fact210, Shared02.fact1039, Shared02.fact1037, Shared02.fact1044, Shared02.fact1038, Shared02.fact1036, fact211, Shared02.fact1051, fact212, Shared02.fact1040, Shared02.fact1042, fact213, Shared02.fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true Shared02.fact1046) (dec_false Shared02.fact1048) (dec_false Shared02.fact1043) (dec_false Shared02.fact1049) (dec_true Shared02.fact1041) (dec_false Shared02.fact1050) (dec_false Shared02.fact1045) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true Shared02.fact1039) (dec_true Shared02.fact1037) (dec_true Shared02.fact1044) (dec_true Shared02.fact1038) (dec_false Shared02.fact1036) (dec_false fact211) (dec_false Shared02.fact1051) (dec_false fact212) (dec_false Shared02.fact1040) (dec_false Shared02.fact1042) (dec_false fact213) (dec_true Shared02.fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared02.fact1047, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared02.fact272, Shared02.fact1031, Shared02.fact1027, Shared02.fact1032, Shared02.fact238, Shared02.fact284, Shared02.fact266, Shared02.fact1019, Shared02.fact1030, Shared02.fact1020, Shared02.fact1022, Shared02.fact224, Shared02.fact1023, Shared02.fact1028, Shared02.fact1024, Shared02.fact204, Shared02.fact1029, Shared02.fact1033, Shared02.fact1026, Shared02.fact1025, Shared02.fact246, Shared02.fact261, Shared02.fact1021⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true Shared02.fact272) (dec_true Shared02.fact1031) (dec_false Shared02.fact1027) (dec_false Shared02.fact1032) (dec_true Shared02.fact238) (dec_false Shared02.fact284) (dec_false Shared02.fact266) (dec_false Shared02.fact1019) (dec_false Shared02.fact1030) (dec_false Shared02.fact1020) (dec_false Shared02.fact1022) (dec_true Shared02.fact224) (dec_true Shared02.fact1023) (dec_true Shared02.fact1028) (dec_true Shared02.fact1024) (dec_false Shared02.fact204) (dec_false Shared02.fact1029) (dec_false Shared02.fact1033) (dec_false Shared02.fact1026) (dec_false Shared02.fact1025) (dec_false Shared02.fact246) (dec_false Shared02.fact261) (dec_true Shared02.fact1021)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact279, realises569⟩
-- 10000000000101010000001: closed-extension(sum(plane, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness610 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact214, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises610 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  Core.mk_realises 4237313 (dec_true fact214) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow610 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact240, realises610⟩
-- 00001000000101010000001: sum(plane, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness611 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises611 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  Core.mk_realises 4237328 (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow611 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact264, realises611⟩
-- 10001000000101010000001: sum(plane, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness612 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact273, fact275, fact277, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact288, fact290, fact291, fact293, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises612 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  Core.mk_realises 4237329 (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact273) (dec_false fact275) (dec_false fact277) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact288) (dec_false fact290) (dec_false fact291) (dec_false fact293) (dec_true fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow612 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact295, realises612⟩
-- 11001000000101010000001: sum(plane, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness613 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) := ⟨fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises613 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  Core.mk_realises 4237331 (dec_true fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow613 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact319, realises613⟩
-- 10001000000111010000001: open-extension(sum(plane, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness625 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact320, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises625 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  Core.mk_realises 4241425 (dec_true fact320) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow625 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))), inferInstance, fact344, realises625⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact345, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact345) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_true fact360) (dec_true fact361) (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact371, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact395, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_true fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact419, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact420, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact420) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_true fact434) (dec_true fact435) (dec_true fact436) (dec_true fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact445, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact1083, Shared00.fact1087, Shared00.fact1076, Shared00.fact1089, Shared00.fact1070, Shared00.fact1090, Shared00.fact1082, Shared00.fact1044, Shared00.fact1080, Shared00.fact1051, Shared00.fact1054, Shared00.fact1065, Shared00.fact1060, Shared00.fact1077, Shared00.fact1062, Shared00.fact1057, Shared00.fact1056, Shared00.fact1093, Shared00.fact1073, Shared00.fact1069, Shared00.fact1074, Shared00.fact1081, Shared00.fact1053⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false Shared00.fact1083) (dec_false Shared00.fact1087) (dec_false Shared00.fact1076) (dec_false Shared00.fact1089) (dec_true Shared00.fact1070) (dec_false Shared00.fact1090) (dec_false Shared00.fact1082) (dec_false Shared00.fact1044) (dec_false Shared00.fact1080) (dec_false Shared00.fact1051) (dec_false Shared00.fact1054) (dec_true Shared00.fact1065) (dec_true Shared00.fact1060) (dec_true Shared00.fact1077) (dec_true Shared00.fact1062) (dec_true Shared00.fact1057) (dec_true Shared00.fact1056) (dec_false Shared00.fact1093) (dec_false Shared00.fact1073) (dec_false Shared00.fact1069) (dec_false Shared00.fact1074) (dec_false Shared00.fact1081) (dec_true Shared00.fact1053)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact1085, realises661⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨Shared01.fact747, Shared01.fact750, Shared01.fact741, Shared01.fact751, Shared01.fact737, Shared01.fact752, Shared01.fact745, fact272, fact274, fact276, fact278, Shared01.fact734, fact446, Shared01.fact742, Shared01.fact731, Shared01.fact729, fact447, Shared01.fact753, fact287, fact289, Shared01.fact739, fact292, Shared01.fact726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true Shared01.fact747) (dec_false Shared01.fact750) (dec_false Shared01.fact741) (dec_false Shared01.fact751) (dec_true Shared01.fact737) (dec_false Shared01.fact752) (dec_false Shared01.fact745) (dec_false fact272) (dec_false fact274) (dec_false fact276) (dec_false fact278) (dec_true Shared01.fact734) (dec_true fact446) (dec_true Shared01.fact742) (dec_true Shared01.fact731) (dec_true Shared01.fact729) (dec_true fact447) (dec_false Shared01.fact753) (dec_false fact287) (dec_false fact289) (dec_false Shared01.fact739) (dec_false fact292) (dec_true Shared01.fact726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, Shared01.fact749, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared03.fact999, Shared03.fact966, Shared03.fact996, Shared03.fact1009, Shared03.fact967, Shared03.fact968, Shared03.fact969, Shared03.fact963, Shared03.fact1000, Shared03.fact971, Shared03.fact970, Shared03.fact985, Shared03.fact979, Shared03.fact984, Shared03.fact981, Shared02.fact350, Shared03.fact976, Shared03.fact1013, Shared03.fact993, Shared03.fact989, Shared03.fact962, Shared03.fact992, Shared02.fact349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared03.fact999) (dec_true Shared03.fact966) (dec_false Shared03.fact996) (dec_false Shared03.fact1009) (dec_true Shared03.fact967) (dec_false Shared03.fact968) (dec_false Shared03.fact969) (dec_false Shared03.fact963) (dec_false Shared03.fact1000) (dec_false Shared03.fact971) (dec_false Shared03.fact970) (dec_true Shared03.fact985) (dec_true Shared03.fact979) (dec_true Shared03.fact984) (dec_true Shared03.fact981) (dec_true Shared02.fact350) (dec_true Shared03.fact976) (dec_false Shared03.fact1013) (dec_false Shared03.fact993) (dec_false Shared03.fact989) (dec_false Shared03.fact962) (dec_false Shared03.fact992) (dec_true Shared02.fact349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared03.fact1005, realises663⟩
-- 11111110000000010100001: cohen-modified-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness670 : (TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank) ∧ (T1Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank) ∧ (T2Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(CompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(PrespectralSpace TopologyByExample.CohenModifiedPlank)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(Finite TopologyByExample.CohenModifiedPlank)) ∧ (¬(Countable TopologyByExample.CohenModifiedPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (BaireSpace TopologyByExample.CohenModifiedPlank) := ⟨fact450, fact449, fact451, fact448, fact452, fact453, fact454, fact456, fact457, fact461, fact460, fact462, fact463, fact459, fact464, fact465, fact466, fact467, fact469, fact468, fact455, fact470, fact472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises670 : Core.studyRow (TopologyByExample.CohenModifiedPlank) = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  Core.mk_realises 4358271 (dec_true fact450) (dec_true fact449) (dec_true fact451) (dec_true fact448) (dec_true fact452) (dec_true fact453) (dec_true fact454) (dec_false fact456) (dec_false fact457) (dec_false fact461) (dec_false fact460) (dec_false fact462) (dec_false fact463) (dec_false fact459) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_true fact467) (dec_false fact469) (dec_false fact468) (dec_false fact455) (dec_false fact470) (dec_true fact472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow670 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CohenModifiedPlank), inferInstance, fact473, realises670⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact474, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact474) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_true fact488) (dec_true fact489) (dec_true fact490) (dec_true fact491) (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_true fact496) (dec_true fact497) (dec_true fact498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact499, realises1101⟩
-- 10001000000111111001111: closed-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1102 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) := ⟨fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1102 : Core.studyRow (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)) = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  Core.mk_realises 7993361 (dec_true fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_true fact512) (dec_true fact513) (dec_true fact514) (dec_true fact515) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_true fact520) (dec_true fact521) (dec_true fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (CofiniteTopology ℕ)), inferInstance, fact523, realises1102⟩
-- 11001000000100000001000: countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1189 : (TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point) ∧ (T1Space TopologyByExample.CountableCoreExample.Point) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(T2Space TopologyByExample.CountableCoreExample.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.CountableCoreExample.Point) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CountableCoreExample.Point)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point) ∧ (¬(CompactSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(Finite TopologyByExample.CountableCoreExample.Point)) ∧ (Countable TopologyByExample.CountableCoreExample.Point) ∧ (¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point)) ∧ (¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point)) ∧ (¬(BaireSpace TopologyByExample.CountableCoreExample.Point)) := ⟨fact524, Shared03.fact499, Shared03.fact534, Shared03.fact535, fact525, Shared03.fact536, fact526, fact527, fact528, fact530, fact529, Shared03.fact512, Shared03.fact533, Shared03.fact495, Shared03.fact496, Shared03.fact509, fact531, fact534, Shared03.fact518, Shared03.fact500, Shared03.fact491, Shared03.fact517, Shared03.fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1189 : Core.studyRow (TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (526355 : Nat).testBit i.val) :=
  Core.mk_realises 526355 (dec_true fact524) (dec_true Shared03.fact499) (dec_false Shared03.fact534) (dec_false Shared03.fact535) (dec_true fact525) (dec_false Shared03.fact536) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact530) (dec_false fact529) (dec_true Shared03.fact512) (dec_false Shared03.fact533) (dec_false Shared03.fact495) (dec_false Shared03.fact496) (dec_false Shared03.fact509) (dec_false fact531) (dec_false fact534) (dec_false Shared03.fact518) (dec_true Shared03.fact500) (dec_false Shared03.fact491) (dec_false Shared03.fact517) (dec_false Shared03.fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526355 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableCoreExample.Point), inferInstance, Shared03.fact526, realises1189⟩
-- 00000000000100000001000: sum(sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros), countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1192 : (¬(TopologyByExample.TDSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) := ⟨fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1192 : Core.studyRow (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (526336 : Nat).testBit i.val) :=
  Core.mk_realises 526336 (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526336 : Nat).testBit i.val) :=
  ⟨(((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)), inferInstance, fact558, realises1192⟩
-- 00001000000100000001000: sum(countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1195 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (526352 : Nat).testBit i.val) :=
  Core.mk_realises 526352 (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_true fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact582, realises1195⟩
-- 10000000000100000001000: sum(countable-branch-space, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1198 : (TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1198 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (526337 : Nat).testBit i.val) :=
  Core.mk_realises 526337 (dec_true fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact606, realises1198⟩
-- 10001000000100000001000: sum(countable-branch-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1201 : (TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) := ⟨fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1201 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (526353 : Nat).testBit i.val) :=
  Core.mk_realises 526353 (dec_true fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_true fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_true fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact630, realises1201⟩
-- 11001000000110000001000: cofinite-point-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1210 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (T1Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (Countable (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) := ⟨Shared03.fact525, Shared03.fact515, Shared03.fact520, Shared03.fact529, Shared03.fact516, Shared03.fact531, Shared03.fact524, Shared03.fact493, Shared03.fact522, Shared03.fact498, Shared03.fact508, Shared03.fact513, Shared03.fact511, Shared03.fact507, Shared03.fact497, Shared03.fact510, Shared03.fact521, Shared03.fact532, Shared03.fact519, Shared03.fact514, Shared03.fact492, Shared03.fact523, Shared03.fact506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1210 : Core.studyRow (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (530451 : Nat).testBit i.val) :=
  Core.mk_realises 530451 (dec_true Shared03.fact525) (dec_true Shared03.fact515) (dec_false Shared03.fact520) (dec_false Shared03.fact529) (dec_true Shared03.fact516) (dec_false Shared03.fact531) (dec_false Shared03.fact524) (dec_false Shared03.fact493) (dec_false Shared03.fact522) (dec_false Shared03.fact498) (dec_false Shared03.fact508) (dec_true Shared03.fact513) (dec_true Shared03.fact511) (dec_false Shared03.fact507) (dec_false Shared03.fact497) (dec_false Shared03.fact510) (dec_false Shared03.fact521) (dec_false Shared03.fact532) (dec_false Shared03.fact519) (dec_true Shared03.fact514) (dec_false Shared03.fact492) (dec_false Shared03.fact523) (dec_false Shared03.fact506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530451 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point), inferInstance, Shared03.fact527, realises1210⟩
-- 11001000000110000001001: cofinite-point-duplicate-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1211 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨Shared00.fact429, Shared00.fact418, Shared00.fact424, Shared00.fact435, Shared00.fact419, Shared00.fact437, Shared00.fact428, Shared00.fact394, Shared00.fact426, Shared00.fact400, Shared00.fact405, Shared00.fact412, Shared00.fact409, Shared00.fact404, Shared00.fact399, Shared00.fact408, Shared00.fact425, Shared00.fact438, Shared00.fact423, Shared00.fact415, Shared00.fact393, Shared00.fact427, Shared00.fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1211 : Core.studyRow (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4724755 : Nat).testBit i.val) :=
  Core.mk_realises 4724755 (dec_true Shared00.fact429) (dec_true Shared00.fact418) (dec_false Shared00.fact424) (dec_false Shared00.fact435) (dec_true Shared00.fact419) (dec_false Shared00.fact437) (dec_false Shared00.fact428) (dec_false Shared00.fact394) (dec_false Shared00.fact426) (dec_false Shared00.fact400) (dec_false Shared00.fact405) (dec_true Shared00.fact412) (dec_true Shared00.fact409) (dec_false Shared00.fact404) (dec_false Shared00.fact399) (dec_false Shared00.fact408) (dec_false Shared00.fact425) (dec_false Shared00.fact438) (dec_false Shared00.fact423) (dec_true Shared00.fact415) (dec_false Shared00.fact393) (dec_false Shared00.fact427) (dec_true Shared00.fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724755 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, Shared00.fact432, realises1211⟩
-- 00000000000110000001000: sum(product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1212 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1212 : Core.studyRow ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (530432 : Nat).testBit i.val) :=
  Core.mk_realises 530432 (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_true fact642) (dec_true fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530432 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, fact654, realises1212⟩
-- 00000000000110000001001: sum(sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (Countable (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1213 : Core.studyRow (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4724736 : Nat).testBit i.val) :=
  Core.mk_realises 4724736 (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724736 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact678, realises1213⟩
-- 00001000000110000000000: sum(sum(telophase, product(cofinite-naturals, spec-reals)), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1214 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1214 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (6160 : Nat).testBit i.val) :=
  Core.mk_realises 6160 (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6160 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, fact702, realises1214⟩
-- 00001000000110000000001: sum(sum(telophase, product(cofinite-reals, spec-reals)), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1215 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1215 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4200464 : Nat).testBit i.val) :=
  Core.mk_realises 4200464 (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200464 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact726, realises1215⟩
-- 00001000000110000001000: sum(cofinite-point-countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1216 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (530448 : Nat).testBit i.val) :=
  Core.mk_realises 530448 (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact750, realises1216⟩
-- 00001000000110000001001: sum(cofinite-point-duplicate-countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1217 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1217 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4724752 : Nat).testBit i.val) :=
  Core.mk_realises 4724752 (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact774, realises1217⟩
-- 10000000000110000000000: sum(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1218 : (TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1218 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (6145 : Nat).testBit i.val) :=
  Core.mk_realises 6145 (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6145 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, fact798, realises1218⟩
-- 10000000000110000000001: sum(closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov))), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1219 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1219 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4200449 : Nat).testBit i.val) :=
  Core.mk_realises 4200449 (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200449 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact822, realises1219⟩
-- 10000000000110000001000: sum(cofinite-point-countable-branch-space, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1220 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1220 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (530433 : Nat).testBit i.val) :=
  Core.mk_realises 530433 (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact846, realises1220⟩
-- 10000000000110000001001: sum(cofinite-point-duplicate-countable-branch-space, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1221 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1221 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4724737 : Nat).testBit i.val) :=
  Core.mk_realises 4724737 (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724737 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact870, realises1221⟩
-- 10001000000110000000000: sum(open-extension(product(telophase, almost-disjoint-noetherian-nat)), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1222 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1222 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (6161 : Nat).testBit i.val) :=
  Core.mk_realises 6161 (dec_true fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6161 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, fact894, realises1222⟩
-- 10001000000110000000001: sum(closed-extension(product(telophase, almost-disjoint-noetherian-nat)), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1223 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1223 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4200465 : Nat).testBit i.val) :=
  Core.mk_realises 4200465 (dec_true fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200465 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact918, realises1223⟩
-- 11001000000010000001001: sum(cofinite-point-duplicate-countable-branch-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1226 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1226 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4722707 : Nat).testBit i.val) :=
  Core.mk_realises 4722707 (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact942, realises1226⟩
-- 11001000000101100001001: sum(alexandroff-duplicate(almost-disjoint-noetherian-nat), column-limit-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1229 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) := ⟨fact945, fact946, fact947, fact948, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact960, fact962, fact963, fact964, fact972, fact973, fact974, fact975, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1229 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)) = (fun i ↦ (4745235 : Nat).testBit i.val) :=
  Core.mk_realises 4745235 (dec_true fact945) (dec_true fact946) (dec_false fact947) (dec_false fact948) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact960) (dec_false fact962) (dec_true fact963) (dec_true fact964) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)), inferInstance, fact982, realises1229⟩
-- 11001000000111100001111: alexandroff-duplicate(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1233 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) := ⟨Shared03.fact71, Shared03.fact37, Shared03.fact67, Shared03.fact39, Shared03.fact43, Shared03.fact45, Shared03.fact46, Shared03.fact42, Shared03.fact69, Shared03.fact48, Shared03.fact47, Shared03.fact61, Shared03.fact55, Shared03.fact68, Shared03.fact58, Shared03.fact53, Shared03.fact64, Shared03.fact75, Shared03.fact65, Shared03.fact63, Shared03.fact66, Shared03.fact70, Shared03.fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1233 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) = (fun i ↦ (7895059 : Nat).testBit i.val) :=
  Core.mk_realises 7895059 (dec_true Shared03.fact71) (dec_true Shared03.fact37) (dec_false Shared03.fact67) (dec_false Shared03.fact39) (dec_true Shared03.fact43) (dec_false Shared03.fact45) (dec_false Shared03.fact46) (dec_false Shared03.fact42) (dec_false Shared03.fact69) (dec_false Shared03.fact48) (dec_false Shared03.fact47) (dec_true Shared03.fact61) (dec_true Shared03.fact55) (dec_true Shared03.fact68) (dec_true Shared03.fact58) (dec_false Shared03.fact53) (dec_false Shared03.fact64) (dec_false Shared03.fact75) (dec_false Shared03.fact65) (dec_true Shared03.fact63) (dec_true Shared03.fact66) (dec_true Shared03.fact70) (dec_true Shared03.fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1233 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895059 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)), inferInstance, Shared03.fact73, realises1233⟩
-- 11001000000111100000101: alexandroff-duplicate(countable-power-cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1235 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Countable (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) := ⟨Shared03.fact116, Shared03.fact77, Shared03.fact109, Shared03.fact79, Shared03.fact83, Shared03.fact85, Shared03.fact86, Shared03.fact82, Shared03.fact113, Shared03.fact88, Shared03.fact87, Shared03.fact97, Shared03.fact93, Shared03.fact111, Shared03.fact95, Shared03.fact91, Shared03.fact112, Shared03.fact120, Shared03.fact106, Shared03.fact104, Shared03.fact108, Shared03.fact115, Shared03.fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1235 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) = (fun i ↦ (5273619 : Nat).testBit i.val) :=
  Core.mk_realises 5273619 (dec_true Shared03.fact116) (dec_true Shared03.fact77) (dec_false Shared03.fact109) (dec_false Shared03.fact79) (dec_true Shared03.fact83) (dec_false Shared03.fact85) (dec_false Shared03.fact86) (dec_false Shared03.fact82) (dec_false Shared03.fact113) (dec_false Shared03.fact88) (dec_false Shared03.fact87) (dec_true Shared03.fact97) (dec_true Shared03.fact93) (dec_true Shared03.fact111) (dec_true Shared03.fact95) (dec_false Shared03.fact91) (dec_false Shared03.fact112) (dec_false Shared03.fact120) (dec_false Shared03.fact106) (dec_false Shared03.fact104) (dec_true Shared03.fact108) (dec_false Shared03.fact115) (dec_true Shared03.fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273619 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)), inferInstance, Shared03.fact118, realises1235⟩
-- 11001000000101100000101: sum(alexandroff-duplicate(countable-power-cofinite-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1240 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) := ⟨fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1240 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)) = (fun i ↦ (5269523 : Nat).testBit i.val) :=
  Core.mk_realises 5269523 (dec_true fact983) (dec_true fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_false fact995) (dec_true fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_false fact1004) (dec_true fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269523 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)), inferInstance, fact1006, realises1240⟩
-- 11001000000110000001110: cofinite-point-coded-cylinder-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1263 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (T1Space (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (Countable (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) := ⟨Shared00.fact386, Shared01.fact528, Shared00.fact382, Shared01.fact543, Shared00.fact378, Shared01.fact537, Shared00.fact385, fact1007, fact1008, fact1009, fact1010, Shared01.fact524, Shared01.fact522, Shared01.fact512, Shared01.fact515, Shared01.fact520, fact1011, fact1013, fact1014, Shared01.fact526, Shared01.fact532, Shared00.fact384, Shared00.fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1263 : Core.studyRow (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) = (fun i ↦ (3676179 : Nat).testBit i.val) :=
  Core.mk_realises 3676179 (dec_true Shared00.fact386) (dec_true Shared01.fact528) (dec_false Shared00.fact382) (dec_false Shared01.fact543) (dec_true Shared00.fact378) (dec_false Shared01.fact537) (dec_false Shared00.fact385) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true Shared01.fact524) (dec_true Shared01.fact522) (dec_false Shared01.fact512) (dec_false Shared01.fact515) (dec_false Shared01.fact520) (dec_false fact1011) (dec_false fact1013) (dec_false fact1014) (dec_true Shared01.fact526) (dec_true Shared01.fact532) (dec_true Shared00.fact384) (dec_false Shared00.fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676179 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point), inferInstance, Shared01.fact541, realises1263⟩
-- 11001000000100000000100: sum(coded-cylinder-space, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1264 : (TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) := ⟨fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1264 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (1050643 : Nat).testBit i.val) :=
  Core.mk_realises 1050643 (dec_true fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_false fact1036) (dec_false fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050643 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1038, realises1264⟩
-- 10001000000110000000100: open-extension(sum(coded-cylinder-space, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1265 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) := ⟨fact1039, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1265 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) = (fun i ↦ (1054737 : Nat).testBit i.val) :=
  Core.mk_realises 1054737 (dec_true fact1039) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_false fact1062) (dec_false fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))), inferInstance, fact1064, realises1265⟩
-- 10001000000100000000101: sum(closed-extension(coded-cylinder-space), discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1268 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1268 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5244945 : Nat).testBit i.val) :=
  Core.mk_realises 5244945 (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_true fact1087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244945 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1088, realises1268⟩
-- 00000000000110000001110: sum(product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1275 : (¬(TopologyByExample.TDSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1275 : Core.studyRow ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3676160 : Nat).testBit i.val) :=
  Core.mk_realises 3676160 (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676160 : Nat).testBit i.val) :=
  ⟨((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1112, realises1275⟩
-- 00001000000100000000100: sum(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1277 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1277 : Core.studyRow ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1050640 : Nat).testBit i.val) :=
  Core.mk_realises 1050640 (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_true fact1133) (dec_false fact1134) (dec_false fact1135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050640 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1136, realises1277⟩
-- 00001000000100000000101: sum(sum(closed-extension(coded-cylinder-space), discrete-reals), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1278 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1278 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5244944 : Nat).testBit i.val) :=
  Core.mk_realises 5244944 (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_true fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1160, realises1278⟩
-- 00001000000100000000110: sum(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1279 : (¬(TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1279 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3147792 : Nat).testBit i.val) :=
  Core.mk_realises 3147792 (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_true fact1182) (dec_false fact1183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147792 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1184, realises1279⟩
-- 00001000000100000001110: sum(coded-cylinder-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1281 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3672080 : Nat).testBit i.val) :=
  Core.mk_realises 3672080 (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_true fact1205) (dec_true fact1206) (dec_false fact1207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1208, realises1281⟩
-- 00001000000100000001111: sum(closed-extension(coded-cylinder-space), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1282 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1282 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7866384 : Nat).testBit i.val) :=
  Core.mk_realises 7866384 (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_true fact1229) (dec_true fact1230) (dec_true fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1232, realises1282⟩
-- 00001000000110000000100: sum(open-extension(sum(coded-cylinder-space, discrete-reals)), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1283 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1283 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (1054736 : Nat).testBit i.val) :=
  Core.mk_realises 1054736 (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_true fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1256, realises1283⟩
-- 00001000000110000000110: sum(sum(telophase, product(cofinite-naturals, nat-top-scott)), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1285 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1285 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3151888 : Nat).testBit i.val) :=
  Core.mk_realises 3151888 (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_false fact1279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1285 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151888 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1280, realises1285⟩
-- 00001000000110000001110: sum(open-extension(coded-cylinder-space), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1287 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1287 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3676176 : Nat).testBit i.val) :=
  Core.mk_realises 3676176 (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302) (dec_false fact1303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1304, realises1287⟩
-- 10000000000100000000100: sum(sum(long-ray, product(telophase, nat-upper-alexandrov)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1289 : (TopologyByExample.TDSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1289 : Core.studyRow (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1050625 : Nat).testBit i.val) :=
  Core.mk_realises 1050625 (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050625 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1328, realises1289⟩
-- 10000000000100000000101: sum(sum(closed-extension(coded-cylinder-space), discrete-reals), closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1290 : (TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1290 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5244929 : Nat).testBit i.val) :=
  Core.mk_realises 5244929 (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_true fact1351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244929 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1352, realises1290⟩
-- 10000000000100000000110: sum(product(line-two-origins, nat-upper-alexandrov), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1291 : (TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1291 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3147777 : Nat).testBit i.val) :=
  Core.mk_realises 3147777 (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_false fact1375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147777 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1376, realises1291⟩
-- 10000000000100000001110: sum(coded-cylinder-space, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1293 : (TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1293 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3672065 : Nat).testBit i.val) :=
  Core.mk_realises 3672065 (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_false fact1399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1293 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1400, realises1293⟩
-- 10000000000100000001111: sum(closed-extension(coded-cylinder-space), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1294 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1294 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7866369 : Nat).testBit i.val) :=
  Core.mk_realises 7866369 (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1424, realises1294⟩
-- 10000000000110000000100: sum(sum(either-or, product(telophase, nat-upper-alexandrov)), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1295 : (TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1295 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1054721 : Nat).testBit i.val) :=
  Core.mk_realises 1054721 (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1295 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054721 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1448, realises1295⟩
-- 10000000000110000000110: sum(product(telophase, nat-upper-alexandrov), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1297 : (TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1297 : Core.studyRow (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3151873 : Nat).testBit i.val) :=
  Core.mk_realises 3151873 (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_true fact1470) (dec_false fact1471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1297 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151873 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1472, realises1297⟩
-- 10000000000110000001110: sum(open-extension(coded-cylinder-space), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1299 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1299 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3676161 : Nat).testBit i.val) :=
  Core.mk_realises 3676161 (dec_true fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492) (dec_true fact1493) (dec_true fact1494) (dec_false fact1495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1299 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676161 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1496, realises1299⟩
-- 10001000000100000000100: sum(sum(coded-cylinder-space, discrete-reals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1301 : (TopologyByExample.TDSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T1Space (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(CompactSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(BaireSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) := ⟨fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1301 : Core.studyRow (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (1050641 : Nat).testBit i.val) :=
  Core.mk_realises 1050641 (dec_true fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050641 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1520, realises1301⟩
-- 10001000000100000000110: sum(sum(plane, product(cofinite-naturals, non-coherent-alexandrov)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1302 : (TopologyByExample.TDSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1302 : Core.studyRow (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3147793 : Nat).testBit i.val) :=
  Core.mk_realises 3147793 (dec_true fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_true fact1542) (dec_false fact1543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147793 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1544, realises1302⟩
-- 10001000000100000000111: sum(closed-extension(coded-cylinder-space), plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1303 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) := ⟨fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1303 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)) = (fun i ↦ (7342097 : Nat).testBit i.val) :=
  Core.mk_realises 7342097 (dec_true fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342097 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)), inferInstance, fact1568, realises1303⟩
-- 11001000000010000001110: sum(cofinite-point-coded-cylinder-space, sum(alexandroff-duplicate(cofinite-naturals), cofinite-point(metric-fan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1307 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) := ⟨fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1307 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) = (fun i ↦ (3674131 : Nat).testBit i.val) :=
  Core.mk_realises 3674131 (dec_true fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674131 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))), inferInstance, fact1592, realises1307⟩
-- 11001000000100000000110: sum(coded-cylinder-space, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1308 : (TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) := ⟨fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1308 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)) = (fun i ↦ (3147795 : Nat).testBit i.val) :=
  Core.mk_realises 3147795 (dec_true fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_false fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147795 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)), inferInstance, fact1616, realises1308⟩
-- 11001000000110000000100: sum(sum(helly-space, product(cofinite-naturals, cantor-two-origins)), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1310 : (TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (T1Space (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1310 : Core.studyRow (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1054739 : Nat).testBit i.val) :=
  Core.mk_realises 1054739 (dec_true fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054739 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1640, realises1310⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
