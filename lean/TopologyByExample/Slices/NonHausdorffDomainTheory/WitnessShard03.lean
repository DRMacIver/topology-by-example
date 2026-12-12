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
import TopologyByExample.Operators.DuplicateTransfers
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConvergentRows
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.CountableScottLattice
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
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
import TopologyByExample.Theorems.PolishSpacesProperties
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp2 := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp3 := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp4 := (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp5 := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)
private noncomputable abbrev sp6 := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)
private noncomputable abbrev sp7 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp11 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))
private noncomputable abbrev sp13 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp14 := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)
private noncomputable abbrev sp15 := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))
private noncomputable abbrev sp16 := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp19 := (TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp21 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)
private noncomputable abbrev sp22 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp23 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))
private noncomputable abbrev sp27 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp30 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp33 := (ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp34 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp39 := (TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp40 := (TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp41 := (TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp42 := TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))
private noncomputable abbrev sp44 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp45 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp46 := TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat
private noncomputable abbrev sp47 := (TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)
private noncomputable abbrev sp48 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)
private noncomputable abbrev sp50 := (TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)
private noncomputable abbrev sp51 := (CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp52 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp53 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp54 := (CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp55 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)
private noncomputable abbrev sp56 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp57 := (CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp59 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp61 := (TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp62 := TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)
private noncomputable abbrev sp63 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp64 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp65 := (TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)
private noncomputable abbrev sp66 := (CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp67 := (CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp68 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp70 := (TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp71 := (ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp72 := TopologyByExample.OpenExtension (OnePoint (ℕ))
private noncomputable abbrev sp73 := (CofiniteTopology ℕ) × (CofiniteTopology ℝ)
private noncomputable abbrev sp74 := (ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp75 := (CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp76 := (ℝ × ℝ) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp77 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1192 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact1 : ¬(T2Space (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact2 : LocallyCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact411 Shared03.fact1193 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact3 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1206 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact4 : ¬(BaireSpace (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1175 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact5 : TopologyByExample.TDSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact366 Shared03.fact1198 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact6 : ¬(T1Space (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1200 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1192 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact8 : ¬(T2Space (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1202 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1187 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1203 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1197 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact12 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic20 _ _ _ Shared03.fact280 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact354 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact289 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact16 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact313 Shared03.fact1182 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact17 : ¬(CompactSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact304 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact18 : LocallyCompactSpace (sp52) :=
  propLogic24 _ _ _ Shared01.fact861 Shared03.fact1193 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact19 : ¬(PrespectralSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact307 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact20 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic24 _ _ _ Shared01.fact846 Shared03.fact1178 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact21 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic20 _ _ _ Shared01.fact874 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact23 : ¬(Finite (sp52)) :=
  propLogic20 _ _ _ Shared03.fact339 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact24 : ¬(Countable (sp52)) :=
  propLogic20 _ _ _ Shared03.fact326 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact25 : ¬(FirstCountableTopology (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1190 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact26 : ¬(SecondCountableTopology (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1196 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact27 : ¬(BaireSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1175 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact28 : T0Space (sp52) :=
  propLogic24 _ _ _ Shared03.fact373 Shared03.fact1199 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact29 : TopologyByExample.TDSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact795 Shared03.fact1198 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact30 : ¬(T1Space (sp17)) :=
  propLogic20 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact31 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact778 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact32 : ¬(T2Space (sp17)) :=
  propLogic20 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact33 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1187 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact34 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1203 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact35 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1197 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact36 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact37 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1195 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact38 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1174 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact39 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1176 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact40 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact761 Shared03.fact1182 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact41 : CompactSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact752 Shared03.fact1180 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact42 : LocallyCompactSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact779 Shared03.fact1193 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact43 : PrespectralSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact756 Shared03.fact1181 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact44 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact749 Shared03.fact1178 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact45 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact765 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact807 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact47 : ¬(Finite (sp17)) :=
  propLogic20 _ _ _ Shared02.fact766 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact48 : ¬(Countable (sp17)) :=
  propLogic20 _ _ _ Shared02.fact763 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact49 : ¬(FirstCountableTopology (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1190 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact50 : ¬(SecondCountableTopology (sp17)) :=
  propLogic20 _ _ _ Shared02.fact785 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact51 : ¬(BaireSpace (sp17)) :=
  propLogic30 _ _ _ Shared03.fact1175 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact52 : T0Space (sp17) :=
  propLogic24 _ _ _ Shared02.fact797 Shared03.fact1199 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact53 : TopologyByExample.TDSpace (sp73) :=
  propLogic13 _ _ _ Shared03.fact796 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact54 : TopologyByExample.TDSpace (sp43) :=
  propLogic25 _ _ fact53 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty (CofiniteTopology ℕ) := by
  have h114 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h114
  have h113 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h114
    exact (inferInstance))
  exact h113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty (CofiniteTopology ℝ) := by
  have h117 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h118 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h117
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h118
  have h119 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h117
    let h_uncountable := h118
    exact (inferInstance))
  let : Infinite ℝ := h119
  have h116 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h117
    let h_uncountable := h118
    let h_infinite := h119
    exact (inferInstance))
  exact h116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty (sp73) := by
  have h115 : Nonempty (CofiniteTopology ℕ) := condition55
  let : Nonempty (CofiniteTopology ℕ) := h115
  have h120 : Nonempty (CofiniteTopology ℝ) := condition56
  let : Nonempty (CofiniteTopology ℝ) := h120
  have h112 : Nonempty (sp73) := inferInstance
  exact h112
private theorem fact58 : ¬(T1Space (sp43)) :=
  have _h121 : Nonempty (sp73) := condition57
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h124 : Nonempty (sp73) := condition57
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact60 : ¬(T2Space (sp43)) :=
  have _h127 : Nonempty (sp73) := condition57
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact61 : TopologyByExample.DSpace (sp73) :=
  propLogic13 _ _ _ Shared03.fact391 Shared03.fact332 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact62 : TopologyByExample.DSpace (sp43) :=
  propLogic25 _ _ fact61 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  have _h135 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h136 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic32 _ _ _ _ _ Shared03.fact7 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact64 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic22 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact65 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  have _h141 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h142 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic29 _ _ _ Shared03.fact8 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact66 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic22 _ _ fact65 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact67 : ¬(AlexandrovDiscrete (sp73)) :=
  have _h147 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h148 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic29 _ _ _ Shared03.fact387 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact68 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic22 _ _ fact67 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact69 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  have _h153 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h154 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic32 _ _ _ _ _ Shared03.fact444 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic22 _ _ fact69 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp73)) :=
  have _h159 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h160 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic29 _ _ _ Shared03.fact393 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact72 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic22 _ _ fact71 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact73 : ¬(TopologyByExample.CSpace (sp73)) :=
  have _h165 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h166 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic29 _ _ _ Shared03.fact392 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact74 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic22 _ _ fact73 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact75 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic13 _ _ _ Shared03.fact30 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact76 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic25 _ _ fact75 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact77 : CompactSpace (sp43) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact78 : LocallyCompactSpace (sp73) :=
  propLogic13 _ _ _ Shared03.fact29 Shared03.fact316 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact79 : LocallyCompactSpace (sp43) :=
  propLogic25 _ _ fact78 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact80 : PrespectralSpace (sp73) :=
  propLogic13 _ _ _ Shared03.fact21 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact81 : PrespectralSpace (sp43) :=
  propLogic25 _ _ fact80 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact82 : TopologicalSpace.NoetherianSpace (sp73) :=
  propLogic13 _ _ _ Shared03.fact20 Shared03.fact314 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact83 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp73)))
private theorem fact84 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic25 _ _ fact83 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact85 : TopologicalSpace.NoetherianSpace (sp43) :=
  propLogic25 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact86 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h192 : Nonempty (sp73) := condition57
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact87 : ¬(Finite (sp73)) :=
  have _h196 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h197 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic29 _ _ _ Shared03.fact35 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact88 : ¬(Finite (sp43)) :=
  propLogic22 _ _ fact87 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact89 : ¬(Countable (sp73)) :=
  have _h202 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h203 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic31 _ _ _ Shared03.fact1185 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact90 : ¬(Countable (sp43)) :=
  propLogic22 _ _ fact89 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact91 : ¬(FirstCountableTopology (sp73)) :=
  have _h208 : Nonempty (CofiniteTopology ℕ) := condition55
  propLogic14 _ _ Shared03.fact342 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact92 : ¬(FirstCountableTopology (sp43)) :=
  propLogic22 _ _ fact91 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact93 : ¬(SecondCountableTopology (sp73)) :=
  have _h213 : Nonempty (CofiniteTopology ℕ) := condition55
  propLogic14 _ _ Shared03.fact357 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact94 : ¬(SecondCountableTopology (sp43)) :=
  propLogic22 _ _ fact93 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact95 : ¬(BaireSpace (sp73)) :=
  have _h218 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h219 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic65 _ _ _ _ _ _ _ Shared03.fact780 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact96 : ¬(BaireSpace (sp43)) :=
  propLogic22 _ _ fact95 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact97 : T0Space (sp73) :=
  propLogic13 _ _ _ Shared03.fact45 Shared03.fact374 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact98 : T0Space (sp43) :=
  propLogic25 _ _ fact97 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact99 : T1Space (sp73) :=
  propLogic13 _ _ _ Shared03.fact0 Shared03.fact331 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact100 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h229 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h230 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic72 _ _ _ Shared03.fact38 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact101 : ¬(T2Space (sp73)) :=
  have _h233 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h234 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic29 _ _ _ Shared03.fact15 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact102 : CompactSpace (sp73) :=
  propLogic13 _ _ _ Shared03.fact18 Shared03.fact1179 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h239 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h240 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic29 _ _ _ Shared03.fact26 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact104 : TopologyByExample.TDSpace (sp33) :=
  propLogic24 _ _ _ Shared00.fact531 Shared03.fact1323 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact105 : T1Space (sp33) :=
  propLogic24 _ _ _ Shared00.fact523 Shared03.fact1326 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1314 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact107 : ¬(T2Space (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1327 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact108 : TopologyByExample.DSpace (sp33) :=
  propLogic24 _ _ _ Shared00.fact524 Shared03.fact1311 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact109 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1328 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact110 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1320 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact111 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1292 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1318 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1293 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1295 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact115 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared02.fact1805 Shared03.fact1304 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact116 : ¬(CompactSpace (sp33)) :=
  propLogic20 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact117 : LocallyCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared02.fact1804 Shared03.fact1315 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact118 : PrespectralSpace (sp33) :=
  propLogic24 _ _ _ Shared00.fact518 Shared03.fact1301 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact119 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1297 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic20 _ _ _ Shared00.fact527 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1329 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact122 : ¬(Finite (sp33)) :=
  propLogic20 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact123 : Countable (sp33) :=
  propLogic24 _ _ _ Shared02.fact1809 Shared03.fact1308 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact124 : ¬(FirstCountableTopology (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1313 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact125 : ¬(SecondCountableTopology (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1319 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact126 : ¬(BaireSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1294 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact127 : T0Space (sp33) :=
  propLogic24 _ _ _ Shared02.fact1816 Shared03.fact1325 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact128 : TopologyByExample.TDSpace (sp69) :=
  propLogic71 _ _ _ Shared00.fact531 Shared03.fact1322 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : T1Space (sp69) :=
  propLogic71 _ _ _ Shared00.fact523 Shared03.fact259 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic69 _ _ _ Shared03.fact984 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(T2Space (sp69)) :=
  propLogic69 _ _ _ Shared03.fact992 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : TopologyByExample.DSpace (sp69) :=
  propLogic71 _ _ _ Shared00.fact524 Shared03.fact979 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic69 _ _ _ Shared03.fact983 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic69 _ _ _ Shared03.fact988 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic69 _ _ _ Shared03.fact176 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic69 _ _ _ Shared03.fact986 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic69 _ _ _ Shared03.fact183 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic69 _ _ _ Shared03.fact182 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic71 _ _ _ Shared02.fact1805 Shared03.fact209 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(CompactSpace (sp69)) :=
  propLogic68 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : LocallyCompactSpace (sp69) :=
  propLogic71 _ _ _ Shared02.fact1804 Shared03.fact208 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : PrespectralSpace (sp69) :=
  propLogic71 _ _ _ Shared00.fact518 Shared03.fact207 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic71 _ _ _ Shared00.fact513 Shared02.fact893 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic68 _ _ _ Shared00.fact527 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic69 _ _ _ Shared03.fact996 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(Finite (sp69)) :=
  propLogic69 _ _ _ Shared03.fact981 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : Countable (sp69) :=
  propLogic71 _ _ _ Shared02.fact1809 Shared03.fact220 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(FirstCountableTopology (sp69)) :=
  propLogic69 _ _ _ Shared03.fact175 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(SecondCountableTopology (sp69)) :=
  propLogic69 _ _ _ Shared03.fact247 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(BaireSpace (sp69)) :=
  propLogic69 _ _ _ Shared03.fact975 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : T0Space (sp69) :=
  propLogic71 _ _ _ Shared02.fact1816 Shared03.fact260 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : T1Space (OnePoint (ℕ)) :=
  propLogic8 _ _ Shared00.fact523 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact153 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact154 : TopologyByExample.TDSpace (sp58) :=
  propLogic71 _ _ _ Shared03.fact1322 fact153 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact155 : T1Space (sp58) :=
  propLogic71 _ _ _ Shared03.fact259 fact152 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact984 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact157 : ¬(T2Space (sp58)) :=
  propLogic68 _ _ _ Shared03.fact992 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact158 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact159 : TopologyByExample.DSpace (sp58) :=
  propLogic71 _ _ _ Shared03.fact979 fact158 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact160 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact983 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact161 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact988 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact162 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic68 _ _ _ Shared03.fact176 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact163 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact986 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact164 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact183 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact182 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact166 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic54 _ _ _ _ Shared02.fact1801 Shared02.fact1805 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
private theorem fact167 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic71 _ _ _ Shared03.fact209 fact166 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact168 : CompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact169 : CompactSpace (sp58) :=
  propLogic71 _ _ _ Shared03.fact199 fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact170 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ _ _ _ _ _ _ Shared02.fact1800 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact171 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic33 _ _ _ fact170 fact166 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact172 : LocallyCompactSpace (sp58) :=
  propLogic71 _ _ _ Shared03.fact208 fact171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact173 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ Shared02.fact1798 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact174 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic16 _ _ _ Shared00.fact504 fact173 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact175 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic46 _ _ _ fact174 fact171 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact176 : PrespectralSpace (sp58) :=
  propLogic71 _ _ _ Shared03.fact207 fact175 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact177 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic57 _ _ _ _ _ _ _ _ _ _ Shared02.fact1800 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact178 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic71 _ _ _ Shared02.fact893 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic14 _ _ Shared00.fact527 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℕ)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic69 _ _ _ fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact996 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact182 : ¬(Finite (sp58)) :=
  propLogic68 _ _ _ Shared03.fact981 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact183 : Countable (OnePoint (ℕ)) :=
  propLogic8 _ _ Shared02.fact1809 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact184 : Countable (sp58) :=
  propLogic71 _ _ _ Shared03.fact220 fact183 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact185 : ¬(FirstCountableTopology (sp58)) :=
  propLogic68 _ _ _ Shared03.fact175 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact186 : ¬(SecondCountableTopology (sp58)) :=
  propLogic68 _ _ _ Shared03.fact247 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact187 : ¬(BaireSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact975 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact188 : T0Space (OnePoint (ℕ)) :=
  propLogic8 _ _ Shared02.fact1816 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact189 : T0Space (sp58) :=
  propLogic71 _ _ _ Shared03.fact260 fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact190 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact191 : ¬(T1Space (sp13)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact193 : ¬(T2Space (sp13)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact194 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact195 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic69 _ _ _ fact194 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact196 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact748 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact197 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic69 _ _ _ fact196 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact198 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact199 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic69 _ _ _ fact198 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact200 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact201 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact740 Shared03.fact1244 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact202 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic71 _ _ _ Shared02.fact1703 fact201 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact203 : TopologyByExample.BSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact725 Shared03.fact1228 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact204 : TopologyByExample.BSpace (sp13) :=
  propLogic71 _ _ _ Shared03.fact210 fact203 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact205 : TopologyByExample.CSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact727 Shared03.fact1232 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact206 : TopologyByExample.CSpace (sp13) :=
  propLogic71 _ _ _ Shared03.fact211 fact205 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact207 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact733 Shared03.fact1236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact208 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic71 _ _ _ Shared03.fact213 fact207 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact209 : ¬(CompactSpace (sp32)) :=
  propLogic69 _ _ _ Shared03.fact1234 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact210 : ¬(CompactSpace (sp13)) :=
  propLogic69 _ _ _ fact209 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact211 : LocallyCompactSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact732 Shared03.fact1242 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact212 : LocallyCompactSpace (sp13) :=
  propLogic71 _ _ _ Shared03.fact212 fact211 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact213 : PrespectralSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact731 Shared03.fact1235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact214 : PrespectralSpace (sp13) :=
  propLogic71 _ _ _ Shared03.fact977 fact213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact215 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic69 _ _ _ Shared03.fact1233 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact216 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic69 _ _ _ fact215 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic69 _ _ _ Shared03.fact1243 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact218 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic69 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact219 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact220 : ¬(Finite (sp13)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact221 : ¬(Countable (sp32)) :=
  propLogic69 _ _ _ Shared03.fact1237 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact222 : ¬(Countable (sp13)) :=
  propLogic69 _ _ _ fact221 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact223 : FirstCountableTopology (sp32) :=
  propLogic71 _ _ _ Shared03.fact737 Shared03.fact1240 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact224 : FirstCountableTopology (sp13) :=
  propLogic71 _ _ _ Shared03.fact434 fact223 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact225 : ¬(SecondCountableTopology (sp32)) :=
  propLogic69 _ _ _ Shared03.fact1245 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact226 : ¬(SecondCountableTopology (sp13)) :=
  propLogic69 _ _ _ fact225 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact227 : ¬(BaireSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact228 : ¬(BaireSpace (sp13)) :=
  propLogic69 _ _ _ fact227 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact229 : T0Space (sp32) :=
  propLogic71 _ _ _ Shared03.fact743 Shared03.fact1248 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact230 : T0Space (sp13) :=
  propLogic71 _ _ _ Shared03.fact261 fact229 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact231 : TopologyByExample.TDSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact744 Shared03.fact1247 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact232 : ¬(T1Space (sp32)) :=
  propLogic68 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact234 : ¬(T2Space (sp32)) :=
  propLogic68 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact235 : AlexandrovDiscrete (sp32) :=
  propLogic71 _ _ _ Shared03.fact724 Shared03.fact1227 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact237 : ¬(Finite (sp32)) :=
  propLogic68 _ _ _ Shared03.fact736 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact238 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact239 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact238 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact240 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact241 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact242 : TopologyByExample.TDSpace (sp31) :=
  propLogic24 _ _ _ fact241 Shared03.fact1143 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : T1Space (sp31) :=
  propLogic24 _ _ _ fact240 Shared03.fact1145 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact1135 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(T2Space (sp31)) :=
  propLogic30 _ _ _ Shared03.fact1147 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact247 : TopologyByExample.DSpace (sp31) :=
  propLogic24 _ _ _ fact246 Shared03.fact1128 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact1148 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact1142 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact251 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact252 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact253 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact254 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ _ fact240 fact253 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact255 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic20 _ _ _ fact254 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic23 _ _ _ fact241 fact254 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact257 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic20 _ _ _ fact256 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic23 _ _ _ fact241 fact254 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact259 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic2 _ _ fact258 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact260 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic20 _ _ _ fact259 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic20 _ _ _ fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact262 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h558 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h557 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact262 h558
    exact h557
private theorem fact264 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact265 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic13 _ _ _ fact239 fact264 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact266 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic13 _ _ _ fact265 fact264 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact267 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact268 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic24 _ _ _ fact267 Shared03.fact1125 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact269 : CompactSpace (sp31) :=
  propLogic24 _ _ _ fact263 Shared03.fact1123 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact270 : LocallyCompactSpace (sp31) :=
  propLogic24 _ _ _ fact266 Shared03.fact1136 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact271 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact238 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact272 : CompactSpace TopologyByExample.DoubleArrow ∧ T2Space TopologyByExample.DoubleArrow ∧ TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic145 _ _ _ _ fact263 fact239 fact271 (fun _ _ _ ↦ «conditional_rule.conditions-imply-stone-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact273 : SpectralSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact272 (fun h1 ↦ «conditional_rule.stone-space-implies-spectral» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
private theorem fact274 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.spectral-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact275 : PrespectralSpace (sp31) :=
  propLogic24 _ _ _ fact274 Shared03.fact1124 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact276 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact1121 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact277 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact278 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact279 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ _ fact277 fact278 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.DoubleArrow)))
private theorem fact280 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic20 _ _ _ fact279 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact1149 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact282 : ¬(Finite (sp31)) :=
  propLogic20 _ _ _ fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact283 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact284 : ¬(Countable (sp31)) :=
  propLogic20 _ _ _ fact283 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact285 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact286 : FirstCountableTopology (sp31) :=
  propLogic24 _ _ _ fact285 Shared03.fact1133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact287 : ¬(SecondCountableTopology (sp31)) :=
  propLogic20 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact288 : ¬(BaireSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact1119 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact289 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact290 : T0Space (sp31) :=
  propLogic24 _ _ _ fact289 Shared03.fact1144 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact291 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact292 : ¬(T1Space (sp30)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact293 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact294 : ¬(T2Space (sp30)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact295 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic69 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact296 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic69 _ _ _ fact295 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact297 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic69 _ _ _ Shared03.fact748 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact298 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic69 _ _ _ fact297 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact299 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic69 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact300 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic69 _ _ _ fact299 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact302 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic71 _ _ _ Shared03.fact572 Shared03.fact740 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact303 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic71 _ _ _ Shared02.fact1703 fact302 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact304 : TopologyByExample.BSpace (sp64) :=
  propLogic71 _ _ _ Shared03.fact550 Shared03.fact725 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact305 : TopologyByExample.BSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact210 fact304 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact306 : TopologyByExample.CSpace (sp64) :=
  propLogic71 _ _ _ Shared03.fact553 Shared03.fact727 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : TopologyByExample.CSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact211 fact306 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact308 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic71 _ _ _ Shared03.fact565 Shared03.fact733 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact309 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact213 fact308 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact310 : ¬(CompactSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact311 : ¬(CompactSpace (sp30)) :=
  propLogic69 _ _ _ fact310 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact312 : LocallyCompactSpace (sp64) :=
  propLogic71 _ _ _ Shared03.fact563 Shared03.fact732 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact313 : LocallyCompactSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact212 fact312 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact314 : PrespectralSpace (sp64) :=
  propLogic71 _ _ _ Shared03.fact564 Shared03.fact731 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : PrespectralSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact977 fact314 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact316 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic71 _ _ _ Shared03.fact557 Shared03.fact729 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact1521 fact316 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact318 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact570 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic69 _ _ _ fact318 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact321 : ¬(Finite (sp30)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact322 : ¬(Countable (sp64)) :=
  propLogic68 _ _ _ Shared03.fact566 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact323 : ¬(Countable (sp30)) :=
  propLogic69 _ _ _ fact322 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact324 : FirstCountableTopology (sp64) :=
  propLogic71 _ _ _ Shared03.fact569 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact325 : FirstCountableTopology (sp30) :=
  propLogic71 _ _ _ Shared03.fact434 fact324 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact326 : ¬(SecondCountableTopology (sp64)) :=
  propLogic68 _ _ _ Shared03.fact573 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact327 : ¬(SecondCountableTopology (sp30)) :=
  propLogic69 _ _ _ fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact328 : ¬(BaireSpace (sp64)) :=
  propLogic69 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact329 : ¬(BaireSpace (sp30)) :=
  propLogic69 _ _ _ fact328 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact330 : T0Space (sp64) :=
  propLogic71 _ _ _ Shared03.fact576 Shared03.fact743 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact331 : T0Space (sp30) :=
  propLogic71 _ _ _ Shared03.fact261 fact330 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact332 : TopologyByExample.TDSpace (sp64) :=
  propLogic71 _ _ _ Shared03.fact575 Shared03.fact744 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact333 : ¬(T1Space (sp64)) :=
  propLogic69 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact334 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic69 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact335 : ¬(T2Space (sp64)) :=
  propLogic69 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : AlexandrovDiscrete (sp64) :=
  propLogic71 _ _ _ Shared03.fact549 Shared03.fact724 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic69 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact338 : ¬(Finite (sp64)) :=
  propLogic68 _ _ _ Shared03.fact558 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact339 : TopologyByExample.TDSpace (sp68) :=
  propLogic71 _ _ _ fact241 Shared03.fact796 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact340 : T1Space (sp68) :=
  propLogic71 _ _ _ fact240 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact342 : ¬(T2Space (sp68)) :=
  propLogic69 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact343 : TopologyByExample.DSpace (sp68) :=
  propLogic71 _ _ _ fact246 Shared03.fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact344 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic69 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact350 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic71 _ _ _ fact267 Shared03.fact30 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact351 : CompactSpace (sp68) :=
  propLogic71 _ _ _ fact263 Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact352 : LocallyCompactSpace (sp68) :=
  propLogic71 _ _ _ fact266 Shared03.fact29 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact353 : PrespectralSpace (sp68) :=
  propLogic71 _ _ _ fact274 Shared03.fact21 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact354 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact355 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic71 _ _ _ fact354 Shared03.fact783 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact356 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic68 _ _ _ fact279 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact357 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact358 : ¬(Finite (sp68)) :=
  propLogic69 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact359 : ¬(Countable (sp68)) :=
  propLogic68 _ _ _ fact283 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact360 : FirstCountableTopology (sp68) :=
  propLogic71 _ _ _ fact285 Shared03.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact361 : ¬(SecondCountableTopology (sp68)) :=
  propLogic68 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact362 : ¬(BaireSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact363 : T0Space (sp68) :=
  propLogic71 _ _ _ fact289 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact364 : TopologyByExample.TDSpace (sp71) :=
  propLogic46 _ _ _ Shared00.fact531 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact365 : TopologyByExample.TDSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact796 fact364 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact366 : T1Space (sp71) :=
  propLogic46 _ _ _ Shared00.fact523 Shared03.fact333 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact367 : T1Space (sp48) :=
  propLogic71 _ _ _ Shared03.fact0 fact366 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact368 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact369 : ¬(T2Space (sp48)) :=
  propLogic68 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact370 : TopologyByExample.DSpace (sp71) :=
  propLogic46 _ _ _ Shared00.fact524 Shared03.fact334 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact371 : TopologyByExample.DSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact391 fact370 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact372 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact373 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact374 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic68 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact375 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact376 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact377 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact378 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic46 _ _ _ Shared02.fact1805 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact379 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact30 fact378 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty ℕ := by
  have h785 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h785
  have h784 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h785
    exact (inferInstance))
  exact h784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h787 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h787
private theorem fact382 : ¬(CompactSpace (sp71)) :=
  have _h786 : Nonempty ℕ := condition380
  have _h788 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic68 _ _ _ Shared00.fact515 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact383 : ¬(CompactSpace (sp48)) :=
  propLogic69 _ _ _ fact382 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact384 : LocallyCompactSpace (sp71) :=
  propLogic46 _ _ _ Shared02.fact1804 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact385 : LocallyCompactSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact29 fact384 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact386 : PrespectralSpace (sp71) :=
  propLogic46 _ _ _ Shared00.fact518 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact387 : PrespectralSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact21 fact386 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact388 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  have _h801 : Nonempty ℕ := condition380
  have _h802 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic81 _ _ _ _ _ Shared03.fact298 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact389 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic69 _ _ _ fact388 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact390 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  have _h807 : Nonempty ℕ := condition380
  have _h808 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic69 _ _ _ Shared03.fact1137 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact391 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic69 _ _ _ fact390 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact392 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact393 : ¬(Finite (sp48)) :=
  propLogic68 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact394 : ¬(Countable (sp71)) :=
  have _h817 : Nonempty ℕ := condition380
  have _h818 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic69 _ _ _ Shared03.fact1126 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact395 : ¬(Countable (sp48)) :=
  propLogic69 _ _ _ fact394 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact396 : FirstCountableTopology (sp71) :=
  propLogic46 _ _ _ Shared00.fact526 Shared03.fact1132 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact397 : FirstCountableTopology (sp48) :=
  propLogic71 _ _ _ Shared03.fact14 fact396 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact398 : SecondCountableTopology (sp71) :=
  propLogic46 _ _ _ Shared00.fact525 Shared03.fact1131 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact399 : SecondCountableTopology (sp48) :=
  propLogic71 _ _ _ Shared03.fact13 fact398 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact400 : ¬(BaireSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact401 : T0Space (sp71) :=
  propLogic46 _ _ _ Shared02.fact1816 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact402 : T0Space (sp48) :=
  propLogic71 _ _ _ Shared03.fact45 fact401 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact403 : TopologyByExample.TDSpace (sp74) :=
  propLogic71 _ _ _ Shared00.fact531 Shared03.fact1321 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact404 : TopologyByExample.TDSpace (sp54) :=
  propLogic71 _ _ _ Shared03.fact796 fact403 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact405 : T1Space (sp74) :=
  propLogic71 _ _ _ Shared00.fact523 Shared03.fact1309 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact406 : T1Space (sp54) :=
  propLogic71 _ _ _ Shared03.fact0 fact405 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic68 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact408 : ¬(T2Space (sp54)) :=
  propLogic68 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact409 : TopologyByExample.DSpace (sp74) :=
  propLogic71 _ _ _ Shared00.fact524 Shared03.fact1310 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact410 : TopologyByExample.DSpace (sp54) :=
  propLogic71 _ _ _ Shared03.fact391 fact409 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact411 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic68 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact412 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic68 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact413 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic68 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic68 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact415 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic68 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact416 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic68 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact417 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic71 _ _ _ Shared02.fact1805 Shared03.fact1303 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact418 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic71 _ _ _ Shared03.fact30 fact417 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact419 : ¬(CompactSpace (sp74)) :=
  propLogic68 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact420 : ¬(CompactSpace (sp54)) :=
  propLogic69 _ _ _ fact419 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact421 : LocallyCompactSpace (sp74) :=
  propLogic71 _ _ _ Shared02.fact1804 Shared03.fact1302 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact422 : LocallyCompactSpace (sp54) :=
  propLogic71 _ _ _ Shared03.fact29 fact421 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact423 : PrespectralSpace (sp74) :=
  propLogic71 _ _ _ Shared00.fact518 Shared03.fact1300 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact424 : PrespectralSpace (sp54) :=
  propLogic71 _ _ _ Shared03.fact21 fact423 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact425 : ¬(TopologyByExample.CoherentSpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact1296 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact426 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic69 _ _ _ fact425 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact427 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic68 _ _ _ Shared00.fact527 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact428 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic69 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact429 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic68 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact430 : ¬(Finite (sp54)) :=
  propLogic68 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact431 : Countable (sp74) :=
  propLogic71 _ _ _ Shared02.fact1809 Shared03.fact1307 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact432 : Countable (sp54) :=
  propLogic71 _ _ _ Shared03.fact23 fact431 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact433 : FirstCountableTopology (sp74) :=
  propLogic71 _ _ _ Shared00.fact526 Shared03.fact1748 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact434 : FirstCountableTopology (sp54) :=
  propLogic71 _ _ _ Shared03.fact14 fact433 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact435 : SecondCountableTopology (sp74) :=
  propLogic71 _ _ _ Shared00.fact525 Shared03.fact1305 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact436 : SecondCountableTopology (sp54) :=
  propLogic71 _ _ _ Shared03.fact13 fact435 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact437 : ¬(BaireSpace (sp54)) :=
  propLogic68 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact438 : T0Space (sp74) :=
  propLogic71 _ _ _ Shared02.fact1816 Shared03.fact1324 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact439 : T0Space (sp54) :=
  propLogic71 _ _ _ Shared03.fact45 fact438 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact440 : TopologyByExample.TDSpace (sp77) :=
  propLogic70 _ _ _ Shared03.fact796 Shared00.fact531 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact441 : T1Space (sp77) :=
  propLogic70 _ _ _ Shared03.fact0 Shared00.fact523 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact442 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic29 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact443 : ¬(T2Space (sp77)) :=
  propLogic29 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact444 : TopologyByExample.DSpace (sp77) :=
  propLogic70 _ _ _ Shared03.fact391 Shared00.fact524 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic29 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact446 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic29 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact447 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic29 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic29 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact449 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic29 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact450 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic29 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact451 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic70 _ _ _ Shared03.fact30 Shared02.fact1805 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact452 : ¬(CompactSpace (sp77)) :=
  propLogic31 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact453 : LocallyCompactSpace (sp77) :=
  propLogic70 _ _ _ Shared03.fact29 Shared02.fact1804 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact454 : PrespectralSpace (sp77) :=
  propLogic70 _ _ _ Shared03.fact21 Shared00.fact518 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact455 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic70 _ _ _ Shared03.fact783 Shared00.fact513 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact456 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic31 _ _ _ Shared00.fact527 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact457 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic29 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact458 : ¬(Finite (sp77)) :=
  propLogic29 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact459 : Countable (sp77) :=
  propLogic70 _ _ _ Shared03.fact23 Shared02.fact1809 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact460 : FirstCountableTopology (sp77) :=
  propLogic70 _ _ _ Shared03.fact14 Shared00.fact526 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact461 : SecondCountableTopology (sp77) :=
  propLogic70 _ _ _ Shared03.fact13 Shared00.fact525 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact462 : ¬(BaireSpace (sp77)) :=
  propLogic29 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact463 : T0Space (sp77) :=
  propLogic70 _ _ _ Shared03.fact45 Shared02.fact1816 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact464 : TopologyByExample.TDSpace (sp75) :=
  propLogic70 _ _ _ Shared03.fact796 fact153 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact465 : T1Space (sp75) :=
  propLogic70 _ _ _ Shared03.fact0 fact152 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact466 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic29 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact467 : ¬(T2Space (sp75)) :=
  propLogic29 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact468 : TopologyByExample.DSpace (sp75) :=
  propLogic70 _ _ _ Shared03.fact391 fact158 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact469 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic29 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact470 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic29 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact471 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic29 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact472 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic29 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact473 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic29 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact474 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic29 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact475 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic70 _ _ _ Shared03.fact30 fact166 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact476 : CompactSpace (sp75) :=
  propLogic70 _ _ _ Shared03.fact18 fact168 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact477 : LocallyCompactSpace (sp75) :=
  propLogic70 _ _ _ Shared03.fact29 fact171 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact478 : PrespectralSpace (sp75) :=
  propLogic70 _ _ _ Shared03.fact21 fact175 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact479 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic70 _ _ _ Shared03.fact783 fact177 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact480 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic31 _ _ _ fact179 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact481 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic29 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact482 : ¬(Finite (sp75)) :=
  propLogic29 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact483 : Countable (sp75) :=
  propLogic70 _ _ _ Shared03.fact23 fact183 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1000 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h999 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic146 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared02.fact1809 Shared02.fact1798 h1000
    exact h999
private theorem fact485 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic8 _ _ Shared00.fact522 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1003 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h998 : FirstCountableTopology (OnePoint (ℕ)) := propLogic33 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact484 fact485 h1003
    exact h998
private theorem fact487 : FirstCountableTopology (sp75) :=
  propLogic70 _ _ _ Shared03.fact14 fact486 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact488 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic147 _ _ _ _ _ _ _ _ Shared02.fact1798 Shared02.fact1809 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact489 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic0 _ _ fact488 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact490 : SecondCountableTopology (sp75) :=
  propLogic70 _ _ _ Shared03.fact13 fact489 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact491 : ¬(BaireSpace (sp75)) :=
  propLogic29 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact492 : T0Space (sp75) :=
  propLogic70 _ _ _ Shared03.fact45 fact188 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact493 : LocallyCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared01.fact861 Shared02.fact1224 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact494 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp44)) :=
  propLogic25 _ _ fact493 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact495 : T1Space (sp44) :=
  propLogic24 _ _ _ Shared01.fact872 Shared02.fact1236 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic30 _ _ _ Shared02.fact1223 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact497 : ¬(T2Space (sp44)) :=
  propLogic30 _ _ _ Shared02.fact1237 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact498 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic20 _ _ _ Shared01.fact874 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact499 : BaireSpace (sp44) :=
  propLogic24 _ _ _ Shared01.fact840 Shared02.fact1204 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact500 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp36)) :=
  propLogic25 _ _ fact2 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact501 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1061 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact502 : ¬(T2Space (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact503 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1072 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact504 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1065 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact505 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1039 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact506 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1063 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact507 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1040 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact508 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1047 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact509 : LocallyCompactSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact411 Shared00.fact1062 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact510 : ¬(PrespectralSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact408 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact511 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact401 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact512 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact441 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact513 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1073 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact514 : ¬(Finite (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1059 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact515 : ¬(FirstCountableTopology (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1060 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact516 : ¬(SecondCountableTopology (sp37)) :=
  propLogic30 _ _ _ Shared00.fact1064 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact517 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic20 _ _ _ Shared03.fact1807 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact518 : ¬(T1Space (sp27)) :=
  propLogic20 _ _ _ Shared03.fact1812 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact519 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1223 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact520 : ¬(T2Space (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1237 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact521 : TopologyByExample.DSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact1804 Shared03.fact335 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact522 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic30 _ _ _ Shared03.fact381 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact523 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic30 _ _ _ Shared03.fact363 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact524 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1201 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact525 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1226 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact526 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1202 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact527 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1205 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact528 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact1798 Shared03.fact321 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact529 : CompactSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact1795 Shared02.fact1208 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact530 : LocallyCompactSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact1789 Shared02.fact1224 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact531 : PrespectralSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact1788 Shared02.fact1211 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact532 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic30 _ _ _ Shared03.fact301 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact533 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1225 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact534 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1239 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact535 : ¬(Finite (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1220 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact536 : ¬(Countable (sp27)) :=
  propLogic30 _ _ _ Shared02.fact1215 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact537 : ¬(FirstCountableTopology (sp27)) :=
  propLogic30 _ _ _ Shared03.fact343 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact538 : ¬(SecondCountableTopology (sp27)) :=
  propLogic30 _ _ _ Shared03.fact358 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact539 : BaireSpace (sp27) :=
  propLogic24 _ _ _ Shared02.fact1465 Shared02.fact1204 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact540 : T0Space (sp27) :=
  propLogic24 _ _ _ Shared03.fact1803 Shared03.fact376 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition541 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1113 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1113
private theorem fact542 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1112 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1114 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition541
  propLogic29 _ _ _ Shared03.fact1170 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact543 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1117 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1118 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition541
  propLogic32 _ _ _ _ _ Shared03.fact1194 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact544 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1121 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1122 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition541
  propLogic29 _ _ _ Shared03.fact1173 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact545 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1125 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1126 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition541
  propLogic29 _ _ _ Shared03.fact1172 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact546 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1129 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1130 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition541
  propLogic31 _ _ _ Shared02.fact879 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact547 : ¬(Finite (sp51)) :=
  have _h1133 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1134 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition541
  propLogic29 _ _ _ Shared03.fact1188 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact548 : ¬(SecondCountableTopology (sp51)) :=
  have _h1137 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition541
  propLogic14 _ _ Shared03.fact357 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact549 : TopologyByExample.TDSpace (sp25) :=
  propLogic25 _ _ fact5 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition550 : Nonempty ℝ := by
  have h1144 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition551 : Nonempty (ℝ × ℝ) := by
  have h1145 : Nonempty ℝ := condition550
  let : Nonempty ℝ := h1145
  have h1146 : Nonempty ℝ := condition550
  let : Nonempty ℝ := h1146
  have h1143 : Nonempty (ℝ × ℝ) := inferInstance
  exact h1143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition552 : Nonempty (sp52) := by
  have h1147 : Nonempty (ℝ × ℝ) := condition551
  let : Nonempty (ℝ × ℝ) := h1147
  have h1142 : Nonempty (sp52) := inferInstance
  exact h1142
private theorem fact553 : ¬(T1Space (sp25)) :=
  have _h1148 : Nonempty (sp52) := condition552
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact554 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1151 : Nonempty (sp52) := condition552
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact555 : ¬(T2Space (sp25)) :=
  have _h1154 : Nonempty (sp52) := condition552
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact556 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic22 _ _ fact9 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact557 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic22 _ _ fact10 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact558 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic22 _ _ fact11 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact559 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic21 _ _ fact12 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact560 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic28 _ _ _ fact13 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact561 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic22 _ _ fact14 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact562 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic22 _ _ fact15 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact563 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic25 _ _ fact16 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact564 : ¬(CompactSpace (sp25)) :=
  propLogic22 _ _ fact17 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact565 : LocallyCompactSpace (sp25) :=
  propLogic25 _ _ fact18 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact566 : ¬(PrespectralSpace (sp25)) :=
  propLogic22 _ _ fact19 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact567 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic25 _ _ fact20 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact568 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic22 _ _ fact21 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact569 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1183 : Nonempty (sp52) := condition552
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact570 : ¬(Finite (sp25)) :=
  propLogic22 _ _ fact23 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact571 : ¬(Countable (sp25)) :=
  propLogic22 _ _ fact24 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact572 : ¬(FirstCountableTopology (sp25)) :=
  propLogic22 _ _ fact25 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact573 : ¬(SecondCountableTopology (sp25)) :=
  propLogic22 _ _ fact26 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact574 : BaireSpace (sp25) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact575 : T0Space (sp25) :=
  propLogic25 _ _ fact28 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact576 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic30 _ _ _ Shared03.fact1808 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact577 : ¬(T1Space (sp53)) :=
  propLogic30 _ _ _ Shared03.fact1813 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact578 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic30 _ _ _ Shared00.fact1061 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact579 : ¬(T2Space (sp53)) :=
  propLogic30 _ _ _ Shared00.fact1071 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact580 : TopologyByExample.DSpace (sp53) :=
  propLogic24 _ _ _ Shared03.fact330 Shared03.fact1805 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact581 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic30 _ _ _ Shared00.fact1072 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact582 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic30 _ _ _ Shared00.fact1065 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic20 _ _ _ Shared03.fact280 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact354 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact289 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact587 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic24 _ _ _ Shared03.fact313 Shared03.fact1799 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact588 : ¬(CompactSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact304 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact589 : LocallyCompactSpace (sp53) :=
  propLogic24 _ _ _ Shared01.fact861 Shared00.fact1062 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact590 : ¬(PrespectralSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact307 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact591 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic24 _ _ _ Shared01.fact846 Shared00.fact1049 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic20 _ _ _ Shared01.fact874 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact594 : ¬(Finite (sp53)) :=
  propLogic20 _ _ _ Shared03.fact339 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact595 : ¬(Countable (sp53)) :=
  propLogic20 _ _ _ Shared03.fact326 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact596 : ¬(FirstCountableTopology (sp53)) :=
  propLogic30 _ _ _ Shared00.fact1060 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact597 : ¬(SecondCountableTopology (sp53)) :=
  propLogic30 _ _ _ Shared00.fact1064 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact598 : BaireSpace (sp53) :=
  propLogic24 _ _ _ Shared01.fact840 Shared03.fact1793 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact599 : T0Space (sp53) :=
  propLogic24 _ _ _ Shared03.fact373 Shared03.fact1810 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact600 : TopologyByExample.TDSpace (sp59) :=
  propLogic71 _ _ _ Shared03.fact366 Shared00.fact718 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact601 : ¬(T1Space (sp59)) :=
  propLogic69 _ _ _ Shared00.fact720 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic69 _ _ _ Shared00.fact713 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact603 : ¬(T2Space (sp59)) :=
  propLogic69 _ _ _ Shared00.fact721 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact604 : TopologyByExample.DSpace (sp59) :=
  propLogic71 _ _ _ Shared03.fact330 Shared00.fact710 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic69 _ _ _ Shared00.fact722 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic69 _ _ _ Shared00.fact717 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact607 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic69 _ _ _ Shared00.fact702 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact608 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic69 _ _ _ Shared00.fact715 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact609 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic69 _ _ _ Shared00.fact703 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact610 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic69 _ _ _ Shared00.fact705 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact611 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic71 _ _ _ Shared03.fact313 Shared00.fact708 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact612 : ¬(CompactSpace (sp59)) :=
  propLogic68 _ _ _ Shared03.fact304 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact613 : LocallyCompactSpace (sp59) :=
  propLogic71 _ _ _ Shared01.fact861 Shared00.fact714 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact614 : ¬(PrespectralSpace (sp59)) :=
  propLogic68 _ _ _ Shared03.fact307 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact615 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic71 _ _ _ Shared01.fact846 Shared00.fact706 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic68 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic69 _ _ _ Shared00.fact723 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact618 : ¬(Finite (sp59)) :=
  propLogic69 _ _ _ Shared00.fact711 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact619 : ¬(Countable (sp59)) :=
  propLogic69 _ _ _ Shared00.fact709 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact620 : ¬(FirstCountableTopology (sp59)) :=
  propLogic69 _ _ _ Shared00.fact712 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact621 : ¬(SecondCountableTopology (sp59)) :=
  propLogic69 _ _ _ Shared00.fact716 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact622 : BaireSpace (sp59) :=
  propLogic71 _ _ _ Shared01.fact840 Shared00.fact704 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact623 : T0Space (sp59) :=
  propLogic71 _ _ _ Shared03.fact373 Shared00.fact719 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact624 : TopologyByExample.TDSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact366 Shared03.fact367 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact625 : T1Space (sp76) :=
  propLogic71 _ _ _ Shared01.fact872 Shared03.fact331 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1191 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact627 : ¬(T2Space (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1201 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact628 : TopologyByExample.DSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact330 Shared03.fact332 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact629 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact630 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact631 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1170 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact632 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1194 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact633 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1173 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact634 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1172 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact635 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact313 Shared03.fact317 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact636 : ¬(CompactSpace (sp76)) :=
  propLogic68 _ _ _ Shared03.fact304 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact637 : LocallyCompactSpace (sp76) :=
  propLogic71 _ _ _ Shared01.fact861 Shared03.fact316 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact638 : ¬(PrespectralSpace (sp76)) :=
  propLogic68 _ _ _ Shared03.fact307 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact639 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic71 _ _ _ Shared01.fact846 Shared00.fact497 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact640 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic68 _ _ _ Shared03.fact350 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact641 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1205 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact642 : ¬(Finite (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1188 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact643 : ¬(Countable (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1185 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact644 : ¬(FirstCountableTopology (sp76)) :=
  propLogic69 _ _ _ Shared03.fact342 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact645 : ¬(SecondCountableTopology (sp76)) :=
  propLogic69 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact646 : BaireSpace (sp76) :=
  propLogic71 _ _ _ Shared01.fact840 Shared03.fact1207 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact647 : T0Space (sp76) :=
  propLogic71 _ _ _ Shared03.fact373 Shared03.fact374 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact648 : TopologyByExample.TDSpace (sp60) :=
  propLogic25 _ _ fact624 («conditional_rule.open-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition649 : Nonempty (sp76) := by
  have h1345 : Nonempty (ℝ × ℝ) := condition551
  let : Nonempty (ℝ × ℝ) := h1345
  have h1344 : Nonempty (sp76) := inferInstance
  exact h1344
private theorem fact650 : ¬(T1Space (sp60)) :=
  have _h1346 : Nonempty (sp76) := condition649
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1349 : Nonempty (sp76) := condition649
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact652 : ¬(T2Space (sp60)) :=
  have _h1352 : Nonempty (sp76) := condition649
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact653 : TopologyByExample.DSpace (sp60) :=
  propLogic25 _ _ fact628 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic22 _ _ fact629 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic22 _ _ fact630 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact656 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic22 _ _ fact631 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic22 _ _ fact632 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic22 _ _ fact633 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic22 _ _ fact634 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact660 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic25 _ _ fact635 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact661 : CompactSpace (sp60) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact662 : LocallyCompactSpace (sp60) :=
  propLogic25 _ _ fact637 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact663 : ¬(PrespectralSpace (sp60)) :=
  propLogic22 _ _ fact638 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact664 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic25 _ _ fact639 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic22 _ _ fact640 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1381 : Nonempty (sp76) := condition649
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact667 : ¬(Finite (sp60)) :=
  propLogic22 _ _ fact642 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact668 : ¬(Countable (sp60)) :=
  propLogic22 _ _ fact643 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact669 : ¬(FirstCountableTopology (sp60)) :=
  propLogic22 _ _ fact644 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact670 : ¬(SecondCountableTopology (sp60)) :=
  propLogic22 _ _ fact645 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact671 : BaireSpace (sp60) :=
  propLogic25 _ _ fact646 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact672 : T0Space (sp60) :=
  propLogic25 _ _ fact647 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact673 : TopologyByExample.TDSpace (sp8) :=
  propLogic25 _ _ fact29 («conditional_rule.closed-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition674 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1400 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition675 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h1401 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition674
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1401
  have h1399 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h1399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition676 : Nonempty (sp17) := by
  have h1402 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition675
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1402
  have h1398 : Nonempty (sp17) := inferInstance
  exact h1398
private theorem fact677 : ¬(T1Space (sp8)) :=
  have _h1403 : Nonempty (sp17) := condition676
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact678 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1406 : Nonempty (sp17) := condition676
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact679 : ¬(T2Space (sp8)) :=
  have _h1409 : Nonempty (sp17) := condition676
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact680 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic22 _ _ fact33 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact681 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic22 _ _ fact34 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact682 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic22 _ _ fact35 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact683 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic21 _ _ fact36 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact684 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic28 _ _ _ fact37 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact685 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic22 _ _ fact38 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact686 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic22 _ _ fact39 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact687 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic25 _ _ fact40 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact688 : CompactSpace (sp8) :=
  propLogic25 _ _ fact41 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact689 : LocallyCompactSpace (sp8) :=
  propLogic25 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact690 : PrespectralSpace (sp8) :=
  propLogic25 _ _ fact43 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact691 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic25 _ _ fact44 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact692 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic22 _ _ fact45 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact693 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1438 : Nonempty (sp17) := condition676
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact694 : ¬(Finite (sp8)) :=
  propLogic22 _ _ fact47 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact695 : ¬(Countable (sp8)) :=
  propLogic22 _ _ fact48 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact696 : ¬(FirstCountableTopology (sp8)) :=
  propLogic22 _ _ fact49 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact697 : ¬(SecondCountableTopology (sp8)) :=
  propLogic22 _ _ fact50 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact698 : BaireSpace (sp8) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact699 : T0Space (sp8) :=
  propLogic25 _ _ fact52 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact700 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic30 _ _ _ Shared03.fact1808 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact701 : ¬(T1Space (sp18)) :=
  propLogic20 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact702 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic20 _ _ _ Shared02.fact778 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact703 : ¬(T2Space (sp18)) :=
  propLogic20 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact704 : TopologyByExample.DSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact764 Shared03.fact1805 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact705 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1072 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact706 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1065 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact707 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1039 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1063 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1040 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact710 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1047 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact711 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact761 Shared03.fact1799 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact712 : CompactSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact752 Shared03.fact1796 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact713 : LocallyCompactSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact779 Shared00.fact1062 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact714 : PrespectralSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact756 Shared00.fact1052 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact715 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact749 Shared00.fact1049 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic20 _ _ _ Shared02.fact765 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic20 _ _ _ Shared02.fact807 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact718 : ¬(Finite (sp18)) :=
  propLogic20 _ _ _ Shared02.fact766 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact719 : ¬(Countable (sp18)) :=
  propLogic20 _ _ _ Shared02.fact763 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact720 : ¬(FirstCountableTopology (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1060 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact721 : ¬(SecondCountableTopology (sp18)) :=
  propLogic20 _ _ _ Shared02.fact785 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact722 : BaireSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact745 Shared03.fact1793 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact723 : T0Space (sp18) :=
  propLogic24 _ _ _ Shared02.fact797 Shared03.fact1810 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact724 : TopologyByExample.TDSpace (sp38) :=
  propLogic71 _ _ _ Shared02.fact795 Shared03.fact367 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact725 : ¬(T1Space (sp38)) :=
  propLogic68 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1191 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact727 : ¬(T2Space (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1201 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact728 : TopologyByExample.DSpace (sp38) :=
  propLogic71 _ _ _ Shared02.fact764 Shared03.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic69 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic69 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact731 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1194 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1173 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1172 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact735 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic71 _ _ _ Shared02.fact761 Shared03.fact317 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact736 : CompactSpace (sp38) :=
  propLogic71 _ _ _ Shared02.fact752 Shared03.fact1179 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact737 : LocallyCompactSpace (sp38) :=
  propLogic71 _ _ _ Shared02.fact779 Shared03.fact316 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact738 : PrespectralSpace (sp38) :=
  propLogic71 _ _ _ Shared02.fact756 Shared03.fact315 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact739 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic71 _ _ _ Shared02.fact749 Shared00.fact497 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact765 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1205 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact742 : ¬(Finite (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1188 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact743 : ¬(Countable (sp38)) :=
  propLogic69 _ _ _ Shared03.fact1185 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact744 : ¬(FirstCountableTopology (sp38)) :=
  propLogic69 _ _ _ Shared03.fact342 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact745 : ¬(SecondCountableTopology (sp38)) :=
  propLogic69 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact746 : BaireSpace (sp38) :=
  propLogic71 _ _ _ Shared02.fact745 Shared03.fact1207 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact747 : T0Space (sp38) :=
  propLogic71 _ _ _ Shared02.fact797 Shared03.fact374 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact748 : TopologyByExample.TDSpace (sp35) :=
  propLogic25 _ _ Shared03.fact1198 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition749 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1553 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition750 : Nonempty (sp66) := by
  have h1552 : Nonempty (CofiniteTopology ℝ) := condition56
  let : Nonempty (CofiniteTopology ℝ) := h1552
  have h1554 : Nonempty TopologyByExample.NatUpperSpace := condition749
  let : Nonempty TopologyByExample.NatUpperSpace := h1554
  have h1551 : Nonempty (sp66) := inferInstance
  exact h1551
private theorem fact751 : ¬(T1Space (sp35)) :=
  have _h1555 : Nonempty (sp66) := condition750
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1558 : Nonempty (sp66) := condition750
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact753 : ¬(T2Space (sp35)) :=
  have _h1561 : Nonempty (sp66) := condition750
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact754 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic22 _ _ Shared03.fact1187 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact755 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic22 _ _ Shared03.fact1203 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic22 _ _ Shared03.fact1197 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic21 _ _ Shared03.fact1171 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1195 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic22 _ _ Shared03.fact1174 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic22 _ _ Shared03.fact1176 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic25 _ _ Shared03.fact1182 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact762 : CompactSpace (sp35) :=
  propLogic25 _ _ Shared03.fact1180 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact763 : LocallyCompactSpace (sp35) :=
  propLogic25 _ _ Shared03.fact1193 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact764 : PrespectralSpace (sp35) :=
  propLogic25 _ _ Shared03.fact1181 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact765 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic25 _ _ Shared03.fact1178 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact766 : TopologicalSpace.NoetherianSpace (sp35) :=
  propLogic25 _ _ Shared03.fact1177 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1590 : Nonempty (sp66) := condition750
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact768 : ¬(Finite (sp35)) :=
  propLogic22 _ _ Shared03.fact1189 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact769 : ¬(Countable (sp35)) :=
  propLogic22 _ _ Shared03.fact1186 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact770 : ¬(FirstCountableTopology (sp35)) :=
  propLogic22 _ _ Shared03.fact1190 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact771 : ¬(SecondCountableTopology (sp35)) :=
  propLogic22 _ _ Shared03.fact1196 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact772 : BaireSpace (sp35) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact773 : T0Space (sp35) :=
  propLogic25 _ _ Shared03.fact1199 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact774 : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank := TopologyByExample.CohenModifiedPlank.scatteredSpace
private theorem fact775 : TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank :=
  propLogic0 _ _ fact774 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact776 : T2Space TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact777 : T1Space TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact778 : TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact779 : TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact777 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact780 : TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank :=
  propLogic0 _ _ fact778 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact781 : TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact782 : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
private theorem fact783 : ¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank) :=
  propLogic2 _ _ fact782 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact784 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank) :=
  propLogic23 _ _ _ fact775 fact783 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact785 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
private theorem fact786 : ¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic2 _ _ fact785 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact787 : ¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic2 _ _ fact786 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact788 : ¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic2 _ _ fact787 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact789 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic7 _ _ _ fact781 fact786 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact790 : ¬(CompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic2 _ _ fact785 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact791 : ¬(PrespectralSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic2 _ _ fact786 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact792 : TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact778 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic9 _ _ fact790 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact794 : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact795 : ¬(Countable TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_countable
private theorem fact796 : ¬(Finite TopologyByExample.CohenModifiedPlank) :=
  propLogic9 _ _ fact795 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact797 : ¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank) :=
  propLogic9 _ _ fact782 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact798 : BaireSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact774 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact799 : T0Space TopologyByExample.CohenModifiedPlank :=
  propLogic0 _ _ fact774 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact800 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact801 : ¬(T1Space (sp11)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact803 : ¬(T2Space (sp11)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact804 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic69 _ _ _ Shared00.fact1513 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact805 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic69 _ _ _ Shared00.fact1540 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact806 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic69 _ _ _ Shared00.fact1533 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact807 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact808 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic71 _ _ _ Shared02.fact1703 Shared00.fact1527 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact809 : TopologyByExample.BSpace (sp24) :=
  propLogic71 _ _ _ Shared03.fact696 Shared03.fact1228 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact810 : TopologyByExample.BSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact210 fact809 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact811 : TopologyByExample.CSpace (sp24) :=
  propLogic71 _ _ _ Shared03.fact698 Shared03.fact1232 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact812 : TopologyByExample.CSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact211 fact811 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact813 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact213 Shared00.fact1509 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact814 : ¬(CompactSpace (sp11)) :=
  propLogic69 _ _ _ Shared00.fact1499 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact815 : LocallyCompactSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact212 Shared00.fact1522 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact816 : PrespectralSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact977 Shared00.fact1504 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact817 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic69 _ _ _ Shared00.fact1497 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact818 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic69 _ _ _ Shared00.fact1524 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact819 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact820 : ¬(Finite (sp11)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact821 : ¬(Countable (sp11)) :=
  propLogic69 _ _ _ Shared00.fact1511 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact822 : FirstCountableTopology (sp11) :=
  propLogic71 _ _ _ Shared03.fact434 Shared00.fact1518 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact823 : ¬(SecondCountableTopology (sp11)) :=
  propLogic69 _ _ _ Shared00.fact1529 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact824 : BaireSpace (sp11) :=
  propLogic71 _ _ _ Shared00.fact642 Shared00.fact1495 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact825 : T0Space (sp11) :=
  propLogic71 _ _ _ Shared03.fact261 Shared00.fact1535 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact826 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact827 : ¬(T1Space (sp29)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact828 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact829 : ¬(T2Space (sp29)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact830 : TopologyByExample.DSpace (sp29) :=
  propLogic71 _ _ _ Shared03.fact424 Shared03.fact1238 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact831 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic71 _ _ _ Shared03.fact1065 Shared03.fact1251 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact832 : TopologyByExample.SoberSpace (sp29) :=
  propLogic71 _ _ _ Shared03.fact1064 Shared03.fact1246 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact833 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact834 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic71 _ _ _ Shared02.fact1703 Shared03.fact1244 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact835 : TopologyByExample.BSpace (sp29) :=
  propLogic71 _ _ _ Shared03.fact210 Shared03.fact1228 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact836 : TopologyByExample.CSpace (sp29) :=
  propLogic71 _ _ _ Shared03.fact211 Shared03.fact1232 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact837 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic71 _ _ _ Shared03.fact213 Shared03.fact1236 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact838 : ¬(CompactSpace (sp29)) :=
  propLogic69 _ _ _ Shared03.fact1234 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact839 : LocallyCompactSpace (sp29) :=
  propLogic71 _ _ _ Shared03.fact212 Shared03.fact1242 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact840 : PrespectralSpace (sp29) :=
  propLogic71 _ _ _ Shared03.fact977 Shared03.fact1235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact841 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic69 _ _ _ Shared03.fact1233 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact842 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic69 _ _ _ Shared03.fact1243 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact843 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact844 : ¬(Finite (sp29)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact845 : ¬(Countable (sp29)) :=
  propLogic69 _ _ _ Shared03.fact1237 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact846 : FirstCountableTopology (sp29) :=
  propLogic71 _ _ _ Shared03.fact434 Shared03.fact1240 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact847 : ¬(SecondCountableTopology (sp29)) :=
  propLogic69 _ _ _ Shared03.fact1245 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact848 : BaireSpace (sp29) :=
  propLogic71 _ _ _ Shared00.fact642 Shared03.fact1231 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact849 : T0Space (sp29) :=
  propLogic71 _ _ _ Shared03.fact261 Shared03.fact1248 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact850 : TopologyByExample.TDSpace (sp24) :=
  propLogic71 _ _ _ Shared03.fact720 Shared03.fact1247 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact851 : AlexandrovDiscrete (sp24) :=
  propLogic71 _ _ _ Shared03.fact695 Shared03.fact1227 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact852 : TopologyByExample.TDSpace (sp45) :=
  propLogic71 _ _ _ fact241 Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact853 : T1Space (sp45) :=
  propLogic71 _ _ _ fact240 Shared03.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact854 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1134 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact855 : ¬(T2Space (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1146 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact856 : TopologyByExample.DSpace (sp45) :=
  propLogic71 _ _ _ fact246 Shared03.fact334 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact857 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact858 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic71 _ _ _ fact857 Shared02.fact1135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact859 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact860 : TopologyByExample.SoberSpace (sp45) :=
  propLogic71 _ _ _ fact859 Shared02.fact1134 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact862 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1139 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1117 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1116 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact865 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic71 _ _ _ fact267 Shared03.fact320 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact866 : CompactSpace (sp45) :=
  propLogic71 _ _ _ fact263 Shared03.fact1122 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact867 : LocallyCompactSpace (sp45) :=
  propLogic71 _ _ _ fact266 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact868 : PrespectralSpace (sp45) :=
  propLogic71 _ _ _ fact274 Shared03.fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact869 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic69 _ _ _ Shared03.fact298 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact870 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1137 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1112 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact872 : ¬(Finite (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1129 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact873 : ¬(Countable (sp45)) :=
  propLogic69 _ _ _ Shared03.fact1126 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact874 : FirstCountableTopology (sp45) :=
  propLogic71 _ _ _ fact285 Shared03.fact1132 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact875 : ¬(SecondCountableTopology (sp45)) :=
  propLogic68 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact876 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact877 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic13 _ _ _ fact876 fact265 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact878 : BaireSpace (sp45) :=
  propLogic71 _ _ _ fact877 Shared01.fact915 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact879 : T0Space (sp45) :=
  propLogic71 _ _ _ fact289 Shared03.fact375 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact880 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact881 : ¬(T1Space (sp23)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact882 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact883 : ¬(T2Space (sp23)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact884 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic69 _ _ _ Shared02.fact1489 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact885 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic69 _ _ _ Shared02.fact1510 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact886 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic69 _ _ _ Shared02.fact1504 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact887 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact888 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic71 _ _ _ Shared02.fact1703 Shared02.fact1499 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact889 : TopologyByExample.BSpace (sp56) :=
  propLogic71 _ _ _ Shared03.fact550 Shared03.fact696 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact890 : TopologyByExample.BSpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact210 fact889 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact891 : TopologyByExample.CSpace (sp56) :=
  propLogic71 _ _ _ Shared03.fact553 Shared03.fact698 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact892 : TopologyByExample.CSpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact211 fact891 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact893 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact213 Shared02.fact1486 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact894 : ¬(CompactSpace (sp23)) :=
  propLogic69 _ _ _ Shared02.fact1482 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact895 : LocallyCompactSpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact212 Shared02.fact1495 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact896 : PrespectralSpace (sp56) :=
  propLogic71 _ _ _ Shared03.fact564 Shared03.fact702 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact897 : PrespectralSpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact977 fact896 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact898 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic71 _ _ _ Shared03.fact557 Shared03.fact700 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact899 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic71 _ _ _ Shared03.fact1521 fact898 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic69 _ _ _ Shared02.fact1497 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact902 : ¬(Finite (sp23)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact903 : ¬(Countable (sp23)) :=
  propLogic69 _ _ _ Shared02.fact1487 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact904 : FirstCountableTopology (sp56) :=
  propLogic71 _ _ _ Shared03.fact569 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact905 : FirstCountableTopology (sp23) :=
  propLogic71 _ _ _ Shared03.fact434 fact904 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact906 : ¬(SecondCountableTopology (sp23)) :=
  propLogic69 _ _ _ Shared02.fact1500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact907 : BaireSpace (sp23) :=
  propLogic71 _ _ _ Shared00.fact642 Shared02.fact1479 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact908 : T0Space (sp23) :=
  propLogic71 _ _ _ Shared03.fact261 Shared02.fact1505 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact909 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact910 : ¬(T1Space (sp61)) :=
  propLogic29 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact912 : ¬(T2Space (sp61)) :=
  propLogic29 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact913 : TopologyByExample.DSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact424 Shared03.fact568 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact914 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact1065 Shared03.fact577 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact915 : TopologyByExample.SoberSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact1064 Shared03.fact574 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact916 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic29 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact917 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic70 _ _ _ Shared02.fact1703 Shared03.fact572 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact918 : TopologyByExample.BSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact210 Shared03.fact550 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact919 : TopologyByExample.CSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact211 Shared03.fact553 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact920 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact213 Shared03.fact565 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact921 : ¬(CompactSpace (sp61)) :=
  propLogic31 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact922 : LocallyCompactSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact212 Shared03.fact563 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact923 : PrespectralSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact977 Shared03.fact564 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact924 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact1521 Shared03.fact557 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact925 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic31 _ _ _ Shared03.fact570 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact927 : ¬(Finite (sp61)) :=
  propLogic31 _ _ _ Shared03.fact558 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact928 : ¬(Countable (sp61)) :=
  propLogic31 _ _ _ Shared03.fact566 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact929 : FirstCountableTopology (sp61) :=
  propLogic70 _ _ _ Shared03.fact434 Shared03.fact569 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact930 : ¬(SecondCountableTopology (sp61)) :=
  propLogic31 _ _ _ Shared03.fact573 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact931 : BaireSpace (sp61) :=
  propLogic70 _ _ _ Shared00.fact642 Shared03.fact552 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact932 : T0Space (sp61) :=
  propLogic70 _ _ _ Shared03.fact261 Shared03.fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact933 : TopologyByExample.TDSpace (sp56) :=
  propLogic71 _ _ _ Shared03.fact575 Shared03.fact720 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact934 : AlexandrovDiscrete (sp56) :=
  propLogic71 _ _ _ Shared03.fact549 Shared03.fact695 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact935 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic148 _ _ _ _ fact239 fact271 fact264 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact936 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h1917 : Nonempty ℕ := condition380
  have _h1918 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic88 _ _ _ Shared03.fact1134 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact937 : ¬(T2Space (sp71)) :=
  have _h1921 : Nonempty ℕ := condition380
  have _h1922 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic69 _ _ _ Shared03.fact1146 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact938 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic46 _ _ _ Shared00.fact533 Shared02.fact1135 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact939 : TopologyByExample.SoberSpace (sp71) :=
  propLogic46 _ _ _ Shared00.fact530 Shared02.fact1134 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp71)) :=
  have _h1929 : Nonempty ℕ := condition380
  have _h1930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic69 _ _ _ Shared03.fact1114 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  have _h1933 : Nonempty ℕ := condition380
  have _h1934 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic86 _ _ _ _ _ Shared03.fact1139 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp71)) :=
  have _h1937 : Nonempty ℕ := condition380
  have _h1938 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic69 _ _ _ Shared03.fact1117 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp71)) :=
  have _h1941 : Nonempty ℕ := condition380
  have _h1942 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic69 _ _ _ Shared03.fact1116 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact944 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h1945 : Nonempty ℕ := condition380
  have _h1946 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic69 _ _ _ Shared03.fact1112 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact945 : ¬(Finite (sp71)) :=
  have _h1949 : Nonempty ℕ := condition380
  have _h1950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic69 _ _ _ Shared03.fact1129 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact946 : BaireSpace (sp71) :=
  have _h1953 : Nonempty ℕ := condition380
  have _h1954 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition381
  propLogic80 _ _ _ _ _ _ _ Shared00.fact508 Shared03.fact319 Shared02.fact1135 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact947 : TopologyByExample.TDSpace (sp26) :=
  propLogic25 _ _ fact404 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition948 : Nonempty (sp54) := by
  have h1960 : Nonempty (CofiniteTopology ℕ) := condition55
  let : Nonempty (CofiniteTopology ℕ) := h1960
  have h1959 : Nonempty (sp54) := inferInstance
  exact h1959
private theorem fact949 : ¬(T1Space (sp26)) :=
  have _h1961 : Nonempty (sp54) := condition948
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact950 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1964 : Nonempty (sp54) := condition948
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact951 : ¬(T2Space (sp26)) :=
  have _h1967 : Nonempty (sp54) := condition948
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact952 : TopologyByExample.DSpace (sp26) :=
  propLogic25 _ _ fact410 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact953 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic22 _ _ fact411 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact954 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic22 _ _ fact412 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact955 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic21 _ _ fact413 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact956 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic28 _ _ _ fact414 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact957 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic22 _ _ fact415 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact958 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic22 _ _ fact416 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact959 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic25 _ _ fact418 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact960 : ¬(CompactSpace (sp26)) :=
  propLogic22 _ _ fact420 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact961 : LocallyCompactSpace (sp26) :=
  propLogic25 _ _ fact422 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact962 : PrespectralSpace (sp26) :=
  propLogic25 _ _ fact424 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact963 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic22 _ _ fact426 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact964 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic22 _ _ fact428 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact965 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1996 : Nonempty (sp54) := condition948
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact966 : ¬(Finite (sp26)) :=
  propLogic22 _ _ fact430 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact967 : Countable (sp26) :=
  propLogic25 _ _ fact432 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact968 : FirstCountableTopology (sp26) :=
  propLogic25 _ _ fact434 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact969 : SecondCountableTopology (sp26) :=
  propLogic25 _ _ fact436 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact970 : BaireSpace (sp26) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact971 : T0Space (sp26) :=
  propLogic25 _ _ fact439 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact972 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact1680 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact973 : ¬(T2Space (sp74)) :=
  propLogic69 _ _ _ Shared02.fact1441 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact974 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic71 _ _ _ Shared00.fact533 Shared03.fact1691 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact975 : TopologyByExample.SoberSpace (sp74) :=
  propLogic71 _ _ _ Shared00.fact530 Shared03.fact1690 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact976 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic69 _ _ _ Shared02.fact226 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact977 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic69 _ _ _ Shared02.fact278 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact978 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic69 _ _ _ Shared02.fact233 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact979 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic69 _ _ _ Shared02.fact232 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact980 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic69 _ _ _ Shared02.fact1447 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact981 : ¬(Finite (sp74)) :=
  propLogic68 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact982 : BaireSpace (sp74) :=
  propLogic71 _ _ _ Shared00.fact508 Shared03.fact1422 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact983 : TopologyByExample.TDSpace (sp70) :=
  propLogic71 _ _ _ Shared00.fact618 fact153 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact984 : ¬(T1Space (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact986 : ¬(T2Space (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact987 : TopologyByExample.DSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1503 fact158 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact988 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic63 _ _ _ _ _ _ _ _ _ _ Shared02.fact1800 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact989 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic71 _ _ _ Shared00.fact620 fact988 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact990 : TopologyByExample.SoberSpace (sp70) :=
  propLogic71 _ _ _ Shared00.fact617 fact170 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact991 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic21 _ _ Shared00.fact515 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact992 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic4 _ _ _ fact152 fact991 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact993 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic69 _ _ _ fact992 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact994 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic23 _ _ _ fact153 fact992 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic69 _ _ _ fact994 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact996 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic23 _ _ _ fact153 fact992 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact997 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic2 _ _ fact996 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic69 _ _ _ fact997 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact999 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic69 _ _ _ fact996 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1000 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1427 fact166 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1001 : ¬(CompactSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1002 : LocallyCompactSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1426 fact171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1003 : PrespectralSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1524 fact175 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1004 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1475 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1007 : ¬(Finite (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1008 : Countable (sp70) :=
  propLogic71 _ _ _ Shared03.fact1435 fact183 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1009 : FirstCountableTopology (sp70) :=
  propLogic71 _ _ _ Shared03.fact1494 fact486 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1010 : SecondCountableTopology (sp70) :=
  propLogic71 _ _ _ Shared03.fact1507 fact489 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1011 : BaireSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ Shared00.fact508 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1012 : BaireSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1551 fact1011 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1013 : T0Space (sp70) :=
  propLogic71 _ _ _ Shared03.fact1452 fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1014 : TopologyByExample.TDSpace (sp72) :=
  propLogic25 _ _ fact153 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1015 : PreconnectedSpace (sp72) :=
  propLogic6 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1016 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic8 _ _ Shared02.fact1815 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1017 : TopologyByExample.ScatteredSpace (sp72) :=
  propLogic25 _ _ fact1016 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1018 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic39 _ _ _ fact1016 fact152 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1019 : TopologyByExample.HasDispersionPoint (sp72) :=
  propLogic149 _ _ fact1018 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1020 : TopologyByExample.HasIsolatedPoint (sp72) :=
  propLogic52 _ _ _ fact1017 fact1019 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp72)) (h2 := h2))
private theorem fact1021 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic9 _ _ fact991 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1022 : 3 ≤ Cardinal.mk (sp72) :=
  propLogic150 _ _ _ _ fact1021 («conditional_rule.open-extension-small-cardinalities» (X := (OnePoint (ℕ))))
private theorem fact1023 : ¬(Subsingleton (sp72)) :=
  propLogic48 _ _ fact1022 (fun h1 ↦ «conditional_rule.at-least-three-points-implies-nontrivial» (X := (sp72)) (h1 := h1))
private theorem fact1024 : ¬(T1Space (sp72)) :=
  propLogic53 _ _ _ _ fact1015 fact1020 fact1023 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp72)))
private theorem fact1025 : PrespectralSpace (sp72) :=
  propLogic25 _ _ fact175 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1026 : T2Space (OnePoint (ℕ)) :=
  propLogic151 _ _ _ Shared02.fact1800 fact173 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1027 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic60 _ _ _ fact1016 fact991 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1028 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic23 _ _ _ fact1026 fact1027 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
private theorem fact1029 : ¬(LocallyPathConnectedSpace (sp72)) :=
  propLogic22 _ _ fact1028 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1030 : ¬(IndiscreteTopology (sp72)) :=
  propLogic2 _ _ fact1029 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp72)))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic36 _ _ _ fact1015 fact1030 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp72)))
private theorem fact1032 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic49 _ _ _ fact1025 fact1031 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp72)))
private theorem fact1033 : CompactSpace (sp72) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1034 : Countable (sp72) :=
  propLogic25 _ _ fact183 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1035 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic60 _ _ _ fact1018 fact991 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1036 : ¬(LocallyConnectedSpace (sp72)) :=
  propLogic22 _ _ fact1035 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1037 : ¬(∃ o : LinearOrder (sp72), @OrderTopology (sp72) _ o.toPreorder) := by
  have h2142 : (∃ o : LinearOrder (sp72), @OrderTopology (sp72) _ o.toPreorder) → (PreconnectedSpace (sp72)) → (LocallyConnectedSpace (sp72)) := by
    clear * -
    let X : Type _ := sp72
    intro h1 h2
    let : PreconnectedSpace (sp72) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp72))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp72))
  have h2137 : ¬(∃ o : LinearOrder (sp72), @OrderTopology (sp72) _ o.toPreorder) := propLogic49 (PreconnectedSpace (sp72)) (∃ o : LinearOrder (sp72), @OrderTopology (sp72) _ o.toPreorder) (LocallyConnectedSpace (sp72)) fact1015 fact1036 h2142
  exact h2137
private theorem fact1038 : ¬(T2Space (sp72)) :=
  propLogic53 _ _ _ _ fact1033 fact1034 fact1037 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp72)))
private theorem fact1039 : TopologyByExample.DSpace (sp72) :=
  propLogic25 _ _ fact158 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1040 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic25 _ _ fact988 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1041 : TopologyByExample.SoberSpace (sp72) :=
  propLogic25 _ _ fact170 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1042 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic22 _ _ fact992 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1043 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic22 _ _ fact994 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1044 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic22 _ _ fact997 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1045 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic22 _ _ fact996 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1046 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic25 _ _ fact166 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1047 : LocallyCompactSpace (sp72) :=
  propLogic25 _ _ fact171 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1048 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic25 _ _ fact177 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic22 _ _ fact179 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1050 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic5 _ _ Shared00.fact514 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact1051 : ¬(Finite (sp72)) :=
  propLogic22 _ _ fact1050 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1052 : FirstCountableTopology (sp72) :=
  propLogic25 _ _ fact486 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1053 : SecondCountableTopology (sp72) :=
  propLogic25 _ _ fact489 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1054 : BaireSpace (sp72) :=
  propLogic25 _ _ fact1011 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1055 : T0Space (sp72) :=
  propLogic25 _ _ fact188 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1056 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact531 fact153 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1057 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact523 fact152 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1058 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic128 _ _ _ _ _ _ _ _ _ _ Shared02.fact1800 Shared00.fact526 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1059 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared02.fact1801 fact1058 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1060 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared02.fact1800 fact1026 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1061 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact524 fact158 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1062 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact533 fact988 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1063 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact530 fact170 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1064 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic69 _ _ _ fact992 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1065 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic69 _ _ _ fact994 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1066 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic69 _ _ _ fact997 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1067 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic69 _ _ _ fact996 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1068 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared02.fact1805 fact166 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1069 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic68 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1070 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared02.fact1804 fact171 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1071 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact518 fact175 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1072 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact513 fact177 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1073 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic68 _ _ _ Shared00.fact527 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1074 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact504 fact174 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1075 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic68 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1076 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared02.fact1809 fact183 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1077 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact526 fact486 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1078 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact525 fact489 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1079 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared00.fact508 fact1011 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1080 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic71 _ _ _ Shared02.fact1816 fact188 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1081 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact55 («conditional_rule.sum-t-d» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1082 : ¬(T1Space (sp28)) :=
  propLogic31 _ _ _ Shared01.fact1346 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact1348 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1084 : ¬(T2Space (sp28)) :=
  propLogic31 _ _ _ Shared01.fact1349 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1085 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
private theorem fact1086 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1085 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1087 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1086 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1088 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1089 : TopologyByExample.DSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact1088 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1090 : TopologyByExample.DSpace (sp28) :=
  propLogic70 _ _ _ fact1089 Shared01.fact36 («conditional_rule.sum-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1091 : TopologyByExample.KCSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1092 : TopologyByExample.WellFilteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1093 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic70 _ _ _ fact1092 Shared01.fact35 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1094 : TopologyByExample.SoberSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1095 : TopologyByExample.SoberSpace (sp28) :=
  propLogic70 _ _ _ fact1094 Shared01.fact34 («conditional_rule.sum-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic31 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1097 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1085 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1098 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1085 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1099 : AlexandrovDiscrete TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic13 _ _ _ fact1097 fact1098 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1100 : TopologyByExample.BSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1099 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1101 : TopologyByExample.CSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1100 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1102 : TopologyByExample.ScottTopologySpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic39 _ _ _ fact1101 fact1089 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1103 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic70 _ _ _ fact1102 Shared01.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1104 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact9 («conditional_rule.sum-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1105 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1106 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact0 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1107 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h2282 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h2282
  have h2283 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h2282
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h2283
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h2282
    let h_infinite := h2283
    exact (Infinite.not_finite))
private theorem fact1108 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic45 _ _ _ fact1085 fact1107 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1109 : ¬(CompactSpace (sp28)) :=
  propLogic29 _ _ _ fact1108 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1110 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact1 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1111 : ¬(PrespectralSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact22 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1112 : TopologyByExample.CoherentSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact1091 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1113 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic70 _ _ _ fact1112 Shared01.fact17 («conditional_rule.sum-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1114 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic9 _ _ fact1108 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1115 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic29 _ _ _ fact1114 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact1350 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1117 : ¬(Finite (sp28)) :=
  propLogic29 _ _ _ fact1107 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1118 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h2304 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h2304
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h2304
    exact (not_countable))
private theorem fact1119 : ¬(Countable (sp28)) :=
  propLogic29 _ _ _ fact1118 («conditional_rule.sum-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1120 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact1086 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1121 : FirstCountableTopology (sp28) :=
  propLogic70 _ _ _ fact1120 Shared01.fact47 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1122 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1085 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1123 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic3 _ _ _ fact1122 fact1118 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1124 : ¬(SecondCountableTopology (sp28)) :=
  propLogic29 _ _ _ fact1123 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1125 : ¬(BaireSpace (sp28)) :=
  propLogic31 _ _ _ Shared01.fact1340 («conditional_rule.sum-baire» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1126 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact1122 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1127 : T0Space (sp28) :=
  propLogic70 _ _ _ fact1126 Shared01.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1128 : TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic1 _ _ Shared03.fact517 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1129 : TopologyByExample.DSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic1 _ _ Shared03.fact517 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1130 : ¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ Shared03.fact532 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1131 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic114 _ _ _ _ Shared03.fact518 Shared03.fact536 Shared03.fact533 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1132 : ¬(TopologyByExample.CSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ Shared03.fact527 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1133 : ¬(TopologyByExample.BSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact1132 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1134 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic29 _ _ _ Shared01.fact1828 («conditional_rule.sum-t-d» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1135 : ¬(T1Space (sp3)) :=
  propLogic29 _ _ _ Shared01.fact1835 («conditional_rule.sum-t1» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1136 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact539 («conditional_rule.sum-kc-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1137 : ¬(T2Space (sp3)) :=
  propLogic31 _ _ _ Shared03.fact543 («conditional_rule.sum-t2» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1138 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic29 _ _ _ Shared01.fact1825 («conditional_rule.sum-d-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1139 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact544 («conditional_rule.sum-well-filtered» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1140 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact541 («conditional_rule.sum-sober» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1141 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic31 _ _ _ fact1130 («conditional_rule.sum-alexandrov» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1142 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic31 _ _ _ fact1131 («conditional_rule.sum-scott» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1143 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic31 _ _ _ fact1133 («conditional_rule.sum-b-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1144 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic31 _ _ _ fact1132 («conditional_rule.sum-c-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1145 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic70 _ _ _ Shared01.fact1819 Shared03.fact536 («conditional_rule.sum-core-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1146 : ¬(CompactSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact526 («conditional_rule.sum-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1147 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact527 («conditional_rule.sum-locally-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1148 : ¬(PrespectralSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact528 («conditional_rule.sum-compact-open-basis» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1149 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact524 («conditional_rule.sum-coherent» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1150 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact540 («conditional_rule.sum-noetherian» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1151 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact534 («conditional_rule.sum-zero-dimensional» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1152 : ¬(Finite (sp3)) :=
  propLogic31 _ _ _ Shared03.fact538 («conditional_rule.sum-finite» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1153 : Countable (sp3) :=
  propLogic70 _ _ _ Shared01.fact1822 Shared03.fact518 («conditional_rule.sum-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1154 : ¬(FirstCountableTopology (sp3)) :=
  propLogic31 _ _ _ Shared03.fact532 («conditional_rule.sum-first-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1155 : ¬(SecondCountableTopology (sp3)) :=
  propLogic31 _ _ _ Shared03.fact533 («conditional_rule.sum-second-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1156 : ¬(BaireSpace (sp3)) :=
  propLogic31 _ _ _ Shared03.fact523 («conditional_rule.sum-baire» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1157 : T0Space (sp3) :=
  propLogic70 _ _ _ Shared01.fact1831 Shared03.fact542 («conditional_rule.sum-t0» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1158 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic31 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1159 : ¬(T1Space (sp39)) :=
  propLogic31 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1160 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact539 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1161 : ¬(T2Space (sp39)) :=
  propLogic29 _ _ _ Shared03.fact543 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1162 : TopologyByExample.DSpace (sp39) :=
  propLogic70 _ _ _ fact1129 Shared03.fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact541 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic29 _ _ _ fact1130 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ fact1131 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic29 _ _ _ fact1133 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic29 _ _ _ fact1132 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1169 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic70 _ _ _ Shared03.fact536 Shared03.fact213 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1170 : ¬(CompactSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact526 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact527 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1172 : ¬(PrespectralSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact528 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1173 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact524 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact540 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1175 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact534 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1176 : ¬(Finite (sp39)) :=
  propLogic29 _ _ _ Shared03.fact538 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1177 : Countable (sp39) :=
  propLogic70 _ _ _ Shared03.fact518 Shared03.fact221 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1178 : ¬(FirstCountableTopology (sp39)) :=
  propLogic29 _ _ _ Shared03.fact532 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1179 : ¬(SecondCountableTopology (sp39)) :=
  propLogic29 _ _ _ Shared03.fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1180 : ¬(BaireSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact523 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1181 : T0Space (sp39) :=
  propLogic70 _ _ _ Shared03.fact542 Shared03.fact261 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1182 : TopologyByExample.TDSpace (sp40) :=
  propLogic70 _ _ _ fact1128 Shared03.fact744 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1183 : ¬(T1Space (sp40)) :=
  propLogic31 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact539 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1185 : ¬(T2Space (sp40)) :=
  propLogic29 _ _ _ Shared03.fact543 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1186 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic31 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1187 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1188 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact541 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1189 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic29 _ _ _ fact1130 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1190 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic29 _ _ _ fact1131 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1191 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic29 _ _ _ fact1133 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1192 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic29 _ _ _ fact1132 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1193 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic70 _ _ _ Shared03.fact536 Shared03.fact733 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1194 : ¬(CompactSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact526 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1195 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact527 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1196 : ¬(PrespectralSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact528 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1197 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact524 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact540 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact534 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1200 : ¬(Finite (sp40)) :=
  propLogic29 _ _ _ Shared03.fact538 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1201 : Countable (sp40) :=
  propLogic70 _ _ _ Shared03.fact518 Shared03.fact734 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1202 : ¬(FirstCountableTopology (sp40)) :=
  propLogic29 _ _ _ Shared03.fact532 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1203 : ¬(SecondCountableTopology (sp40)) :=
  propLogic29 _ _ _ Shared03.fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1204 : ¬(BaireSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact523 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1205 : T0Space (sp40) :=
  propLogic70 _ _ _ Shared03.fact542 Shared03.fact743 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1206 : TopologyByExample.TDSpace (sp41) :=
  propLogic70 _ _ _ fact1128 Shared02.fact1462 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1207 : ¬(T1Space (sp41)) :=
  propLogic31 _ _ _ Shared02.fact1464 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1208 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact539 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1209 : ¬(T2Space (sp41)) :=
  propLogic29 _ _ _ Shared03.fact543 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1210 : TopologyByExample.DSpace (sp41) :=
  propLogic70 _ _ _ fact1129 Shared02.fact1459 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1211 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1212 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact541 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1213 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic29 _ _ _ fact1130 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1214 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic29 _ _ _ fact1131 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1215 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic29 _ _ _ fact1133 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1216 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic29 _ _ _ fact1132 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1217 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic70 _ _ _ Shared03.fact536 Shared02.fact1453 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1218 : ¬(CompactSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact526 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1219 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact527 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1220 : ¬(PrespectralSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact528 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1221 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact524 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1222 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact540 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1223 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact534 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1224 : ¬(Finite (sp41)) :=
  propLogic29 _ _ _ Shared03.fact538 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1225 : Countable (sp41) :=
  propLogic70 _ _ _ Shared03.fact518 Shared02.fact1455 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1226 : ¬(FirstCountableTopology (sp41)) :=
  propLogic29 _ _ _ Shared03.fact532 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1227 : ¬(SecondCountableTopology (sp41)) :=
  propLogic29 _ _ _ Shared03.fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1228 : ¬(BaireSpace (sp41)) :=
  propLogic29 _ _ _ Shared03.fact523 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1229 : T0Space (sp41) :=
  propLogic70 _ _ _ Shared03.fact542 Shared02.fact1456 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1230 : T1Space TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact1231 : TopologyByExample.TDSpace TopologyByExample.ColumnLimitGrid :=
  propLogic1 _ _ fact1230 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1232 : TopologyByExample.TDSpace (sp16) :=
  propLogic70 _ _ _ Shared02.fact37 fact1231 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1233 : T1Space (sp16) :=
  propLogic70 _ _ _ Shared02.fact26 fact1230 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1234 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact31 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1235 : ¬(T2Space (sp16)) :=
  propLogic29 _ _ _ Shared02.fact41 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1236 : TopologyByExample.DSpace TopologyByExample.ColumnLimitGrid :=
  propLogic1 _ _ fact1230 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1237 : TopologyByExample.DSpace (sp16) :=
  propLogic70 _ _ _ Shared02.fact27 fact1236 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1238 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact42 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1239 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact36 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1240 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic29 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact34 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact7 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact6 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1244 : PrespectralSpace TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact1245 : LocallyCompactSpace TopologyByExample.ColumnLimitGrid :=
  propLogic0 _ _ fact1244 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1246 : TopologyByExample.CoreCompactSpace TopologyByExample.ColumnLimitGrid :=
  propLogic1 _ _ fact1245 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1247 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic70 _ _ _ Shared02.fact25 fact1246 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1248 : ¬(CompactSpace TopologyByExample.ColumnLimitGrid) := TopologyByExample.ColumnLimitGrid.not_compactSpace
private theorem fact1249 : ¬(CompactSpace (sp16)) :=
  propLogic31 _ _ _ fact1248 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1250 : LocallyCompactSpace (sp16) :=
  propLogic70 _ _ _ Shared02.fact32 fact1245 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1251 : PrespectralSpace (sp16) :=
  propLogic70 _ _ _ Shared02.fact17 fact1244 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1252 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact13 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact33 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1254 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic29 _ _ _ Shared02.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1255 : ¬(Finite (sp16)) :=
  propLogic29 _ _ _ Shared02.fact28 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1256 : Countable TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact1257 : Countable (sp16) :=
  propLogic70 _ _ _ Shared02.fact4 fact1256 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1258 : ¬(FirstCountableTopology (sp16)) :=
  propLogic29 _ _ _ Shared02.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1259 : ¬(SecondCountableTopology (sp16)) :=
  propLogic29 _ _ _ Shared02.fact5 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1260 : TopologyByExample.ScatteredSpace TopologyByExample.ColumnLimitGrid := TopologyByExample.ColumnLimitGrid.scatteredSpace
private theorem fact1261 : BaireSpace TopologyByExample.ColumnLimitGrid :=
  propLogic1 _ _ fact1260 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1262 : BaireSpace (sp16) :=
  propLogic70 _ _ _ Shared02.fact8 fact1261 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1263 : T0Space TopologyByExample.ColumnLimitGrid :=
  propLogic1 _ _ fact1230 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1264 : T0Space (sp16) :=
  propLogic70 _ _ _ Shared02.fact39 fact1263 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1265 : PrespectralSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic125 _ _ _ Shared03.fact21 Shared03.fact18 («conditional_rule.countable-power-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact1266 : PrespectralSpace (sp62) :=
  propLogic8 _ _ fact1265 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (ℕ → CofiniteTopology ℕ)))
private theorem fact1267 : TopologyByExample.TDSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact87 Shared00.fact531 («conditional_rule.sum-t-d» (X := (sp62)) (Y := (ℕ)))
private theorem fact1268 : T1Space (sp49) :=
  propLogic70 _ _ _ Shared03.fact51 Shared00.fact523 («conditional_rule.sum-t1» (X := (sp62)) (Y := (ℕ)))
private theorem fact1269 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact83 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := (ℕ)))
private theorem fact1270 : ¬(T2Space (sp49)) :=
  propLogic29 _ _ _ Shared03.fact94 («conditional_rule.sum-t2» (X := (sp62)) (Y := (ℕ)))
private theorem fact1271 : TopologyByExample.DSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact57 Shared00.fact524 («conditional_rule.sum-d-space» (X := (sp62)) (Y := (ℕ)))
private theorem fact1272 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact96 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := (ℕ)))
private theorem fact1273 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact59 («conditional_rule.sum-sober» (X := (sp62)) (Y := (ℕ)))
private theorem fact1274 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic29 _ _ _ Shared03.fact56 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := (ℕ)))
private theorem fact1275 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact88 («conditional_rule.sum-scott» (X := (sp62)) (Y := (ℕ)))
private theorem fact1276 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact61 («conditional_rule.sum-b-space» (X := (sp62)) (Y := (ℕ)))
private theorem fact1277 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact60 («conditional_rule.sum-c-space» (X := (sp62)) (Y := (ℕ)))
private theorem fact1278 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact70 Shared02.fact1805 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := (ℕ)))
private theorem fact1279 : ¬(CompactSpace (sp49)) :=
  propLogic31 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (sp62)) (Y := (ℕ)))
private theorem fact1280 : LocallyCompactSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact85 Shared02.fact1804 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := (ℕ)))
private theorem fact1281 : PrespectralSpace (sp49) :=
  propLogic70 _ _ _ fact1266 Shared00.fact518 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := (ℕ)))
private theorem fact1282 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact64 («conditional_rule.sum-coherent» (X := (sp62)) (Y := (ℕ)))
private theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact86 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := (ℕ)))
private theorem fact1284 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact97 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := (ℕ)))
private theorem fact1285 : ¬(Finite (sp49)) :=
  propLogic29 _ _ _ Shared03.fact79 («conditional_rule.sum-finite» (X := (sp62)) (Y := (ℕ)))
private theorem fact1286 : ¬(Countable (sp49)) :=
  propLogic29 _ _ _ Shared03.fact75 («conditional_rule.sum-countable» (X := (sp62)) (Y := (ℕ)))
private theorem fact1287 : FirstCountableTopology (sp49) :=
  propLogic70 _ _ _ Shared03.fact81 Shared00.fact526 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := (ℕ)))
private theorem fact1288 : ¬(SecondCountableTopology (sp49)) :=
  propLogic29 _ _ _ Shared03.fact90 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := (ℕ)))
private theorem fact1289 : BaireSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact62 Shared00.fact508 («conditional_rule.sum-baire» (X := (sp62)) (Y := (ℕ)))
private theorem fact1290 : T0Space (sp49) :=
  propLogic70 _ _ _ Shared03.fact92 Shared02.fact1816 («conditional_rule.sum-t0» (X := (sp62)) (Y := (ℕ)))
private theorem fact1291 : TopologyByExample.TDSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact42 Shared00.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1292 : T1Space (sp55) :=
  propLogic70 _ _ _ Shared03.fact1 Shared00.fact523 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1293 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact39 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1294 : ¬(T2Space (sp55)) :=
  propLogic29 _ _ _ Shared03.fact47 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1295 : TopologyByExample.DSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact6 Shared00.fact524 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1296 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact48 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1297 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact9 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1298 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic29 _ _ _ Shared03.fact5 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1299 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact43 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1300 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1301 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact10 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1302 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact31 Shared02.fact1805 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1303 : ¬(CompactSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1304 : LocallyCompactSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact40 Shared02.fact1804 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1305 : PrespectralSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact22 Shared00.fact518 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1306 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact17 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1307 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact41 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1308 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact49 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1309 : ¬(Finite (sp55)) :=
  propLogic29 _ _ _ Shared03.fact36 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1310 : Countable (sp55) :=
  propLogic70 _ _ _ Shared03.fact32 Shared02.fact1809 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1311 : FirstCountableTopology (sp55) :=
  propLogic70 _ _ _ Shared03.fact37 Shared00.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1312 : SecondCountableTopology (sp55) :=
  propLogic70 _ _ _ Shared03.fact44 Shared00.fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1313 : BaireSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact12 Shared00.fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1314 : T0Space (sp55) :=
  propLogic70 _ _ _ Shared03.fact46 Shared02.fact1816 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1315 : TopologyByExample.TDSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact87 Shared03.fact1397 («conditional_rule.sum-t-d» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1316 : T1Space (sp15) :=
  propLogic70 _ _ _ Shared03.fact51 Shared03.fact1385 («conditional_rule.sum-t1» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1317 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact83 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1318 : ¬(T2Space (sp15)) :=
  propLogic29 _ _ _ Shared03.fact94 («conditional_rule.sum-t2» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1319 : TopologyByExample.DSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact57 Shared03.fact1386 («conditional_rule.sum-d-space» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1320 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact96 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1321 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact59 («conditional_rule.sum-sober» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1322 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic29 _ _ _ Shared03.fact56 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1323 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact88 («conditional_rule.sum-scott» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1324 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact61 («conditional_rule.sum-b-space» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1325 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact60 («conditional_rule.sum-c-space» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1326 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic31 _ _ _ Shared03.fact1379 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1327 : CompactSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact66 Shared03.fact1369 («conditional_rule.sum-compact» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1328 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic31 _ _ _ Shared03.fact1392 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1329 : ¬(PrespectralSpace (sp15)) :=
  propLogic31 _ _ _ Shared03.fact1373 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1330 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact64 («conditional_rule.sum-coherent» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1331 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact86 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1332 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact97 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1333 : ¬(Finite (sp15)) :=
  propLogic29 _ _ _ Shared03.fact79 («conditional_rule.sum-finite» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1334 : ¬(Countable (sp15)) :=
  propLogic29 _ _ _ Shared03.fact75 («conditional_rule.sum-countable» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1335 : FirstCountableTopology (sp15) :=
  propLogic70 _ _ _ Shared03.fact81 Shared03.fact1389 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1336 : ¬(SecondCountableTopology (sp15)) :=
  propLogic29 _ _ _ Shared03.fact90 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1337 : BaireSpace (sp15) :=
  propLogic70 _ _ _ Shared03.fact62 Shared03.fact1366 («conditional_rule.sum-baire» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1338 : T0Space (sp15) :=
  propLogic70 _ _ _ Shared03.fact92 Shared03.fact1400 («conditional_rule.sum-t0» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1339 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic2 _ _ Shared03.fact817 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp42)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic22 _ _ fact1339 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact1341 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic116 _ _ _ _ Shared03.fact819 Shared03.fact813 Shared03.fact817 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (sp42)))
private theorem fact1342 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic22 _ _ fact1341 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact1343 : ¬(PrespectralSpace (sp42)) :=
  propLogic5 _ _ Shared03.fact583 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1344 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic2 _ _ fact1343 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp42)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic22 _ _ fact1344 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic2 _ _ Shared03.fact817 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp42)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic22 _ _ fact1346 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact1348 : ¬(PrespectralSpace (sp20)) :=
  propLogic22 _ _ fact1343 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact1349 : ¬(CompactSpace (sp42)) :=
  propLogic5 _ _ Shared03.fact615 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1350 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic9 _ _ fact1349 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp42)))
private theorem fact1351 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic22 _ _ fact1350 («conditional_rule.open-extension-noetherian» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1352 : Nonempty (sp42) := by
  have h2761 : Nonempty (sp42) := TopologyByExample.AlexandroffDuplicate.nonempty
  exact h2761
private theorem fact1353 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2762 : Nonempty (sp42) := condition1352
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1354 : ¬(Finite (sp42)) :=
  propLogic5 _ _ Shared03.fact616 («conditional_rule.alexandroff-duplicate-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1355 : ¬(Finite (sp20)) :=
  propLogic22 _ _ fact1354 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact1356 : Countable (sp20) :=
  propLogic25 _ _ Shared03.fact819 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact1357 : TopologyByExample.TDSpace (sp22) :=
  propLogic70 _ _ _ Shared03.fact824 Shared03.fact575 («conditional_rule.sum-t-d» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1358 : TopologyByExample.TDSpace (sp12) :=
  propLogic25 _ _ fact1357 («conditional_rule.open-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1359 : Nonempty (sp22) := by
  have h2776 : Nonempty (sp42) := condition1352
  let : Nonempty (sp42) := h2776
  have h2775 : Nonempty (sp22) := inferInstance
  exact h2775
private theorem fact1360 : ¬(T1Space (sp12)) :=
  have _h2777 : Nonempty (sp22) := condition1359
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact1361 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2780 : Nonempty (sp22) := condition1359
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact1362 : ¬(T2Space (sp12)) :=
  have _h2783 : Nonempty (sp22) := condition1359
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact1363 : TopologyByExample.DSpace (sp22) :=
  propLogic70 _ _ _ Shared03.fact811 Shared03.fact568 («conditional_rule.sum-d-space» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1364 : TopologyByExample.DSpace (sp12) :=
  propLogic25 _ _ fact1363 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact1365 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic29 _ _ _ Shared03.fact831 («conditional_rule.sum-well-filtered» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1366 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic22 _ _ fact1365 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact1367 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic29 _ _ _ Shared03.fact822 («conditional_rule.sum-sober» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1368 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic22 _ _ fact1367 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact1369 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic29 _ _ _ fact1339 («conditional_rule.sum-alexandrov» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1370 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic22 _ _ fact1369 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact1371 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic29 _ _ _ fact1341 («conditional_rule.sum-scott» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic22 _ _ fact1371 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic29 _ _ _ fact1344 («conditional_rule.sum-b-space» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1374 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic22 _ _ fact1373 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact1375 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic29 _ _ _ fact1346 («conditional_rule.sum-c-space» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1376 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic22 _ _ fact1375 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact1377 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic70 _ _ _ Shared03.fact808 Shared03.fact565 («conditional_rule.sum-core-compact» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1378 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic25 _ _ fact1377 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact1379 : CompactSpace (sp12) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact1380 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic29 _ _ _ Shared03.fact817 («conditional_rule.sum-locally-compact» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1381 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic22 _ _ fact1380 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact1382 : ¬(PrespectralSpace (sp22)) :=
  propLogic29 _ _ _ fact1343 («conditional_rule.sum-compact-open-basis» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1383 : ¬(PrespectralSpace (sp12)) :=
  propLogic22 _ _ fact1382 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic29 _ _ _ Shared03.fact805 («conditional_rule.sum-coherent» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1385 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic22 _ _ fact1384 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic31 _ _ _ Shared03.fact570 («conditional_rule.sum-noetherian» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1387 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic22 _ _ fact1386 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact1388 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2836 : Nonempty (sp22) := condition1359
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact1389 : ¬(Finite (sp22)) :=
  propLogic31 _ _ _ Shared03.fact558 («conditional_rule.sum-finite» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1390 : ¬(Finite (sp12)) :=
  propLogic22 _ _ fact1389 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact1391 : ¬(Countable (sp22)) :=
  propLogic31 _ _ _ Shared03.fact566 («conditional_rule.sum-countable» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1392 : ¬(Countable (sp12)) :=
  propLogic22 _ _ fact1391 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact1393 : FirstCountableTopology (sp22) :=
  propLogic70 _ _ _ Shared03.fact813 Shared03.fact569 («conditional_rule.sum-first-countable» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1394 : FirstCountableTopology (sp12) :=
  propLogic25 _ _ fact1393 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact1395 : ¬(SecondCountableTopology (sp22)) :=
  propLogic31 _ _ _ Shared03.fact573 («conditional_rule.sum-second-countable» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1396 : ¬(SecondCountableTopology (sp12)) :=
  propLogic22 _ _ fact1395 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact1397 : BaireSpace (sp22) :=
  propLogic70 _ _ _ Shared03.fact803 Shared03.fact552 («conditional_rule.sum-baire» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1398 : BaireSpace (sp12) :=
  propLogic25 _ _ fact1397 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact1399 : T0Space (sp22) :=
  propLogic70 _ _ _ Shared03.fact826 Shared03.fact576 («conditional_rule.sum-t0» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1400 : T0Space (sp12) :=
  propLogic25 _ _ fact1399 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic5 _ _ Shared02.fact547 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1402 : ¬(T2Space (sp42)) :=
  propLogic5 _ _ Shared02.fact553 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1403 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic39 _ _ _ Shared02.fact528 Shared03.fact609 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1404 : ¬(CompletelyRegularSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic7 _ _ _ fact1403 Shared02.fact546 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1405 : ¬(CompletelyRegularSpace (sp42)) :=
  propLogic5 _ _ fact1404 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1406 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic9 _ _ fact1405 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp42)))
private theorem fact1407 : T1Space (sp22) :=
  propLogic70 _ _ _ Shared03.fact810 Shared03.fact567 («conditional_rule.sum-t1» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic29 _ _ _ fact1401 («conditional_rule.sum-kc-space» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1409 : ¬(T2Space (sp22)) :=
  propLogic29 _ _ _ fact1402 («conditional_rule.sum-t2» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1410 : ¬(CompactSpace (sp22)) :=
  propLogic31 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic29 _ _ _ fact1406 («conditional_rule.sum-zero-dimensional» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1412 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic29 _ _ _ Shared03.fact1754 («conditional_rule.sum-t-d» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1413 : ¬(T1Space (sp0)) :=
  propLogic29 _ _ _ Shared03.fact1756 («conditional_rule.sum-t1» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic31 _ _ _ fact1401 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1415 : ¬(T2Space (sp0)) :=
  propLogic31 _ _ _ fact1402 («conditional_rule.sum-t2» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1416 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic29 _ _ _ Shared03.fact1747 («conditional_rule.sum-d-space» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact831 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact822 («conditional_rule.sum-sober» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic31 _ _ _ fact1339 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic31 _ _ _ fact1341 («conditional_rule.sum-scott» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ _ fact1344 («conditional_rule.sum-b-space» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ _ fact1346 («conditional_rule.sum-c-space» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic70 _ _ _ Shared03.fact1744 Shared03.fact808 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1424 : ¬(CompactSpace (sp0)) :=
  propLogic31 _ _ _ fact1349 («conditional_rule.sum-compact» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1425 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact817 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1426 : ¬(PrespectralSpace (sp0)) :=
  propLogic31 _ _ _ fact1343 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1427 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact805 («conditional_rule.sum-coherent» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ _ fact1350 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic31 _ _ _ fact1406 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1430 : ¬(Finite (sp0)) :=
  propLogic31 _ _ _ fact1354 («conditional_rule.sum-finite» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1431 : Countable (sp0) :=
  propLogic70 _ _ _ Shared03.fact1745 Shared03.fact819 («conditional_rule.sum-countable» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1432 : FirstCountableTopology (sp0) :=
  propLogic70 _ _ _ Shared03.fact1750 Shared03.fact813 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1433 : SecondCountableTopology (sp0) :=
  propLogic70 _ _ _ Shared03.fact1752 Shared03.fact820 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1434 : BaireSpace (sp0) :=
  propLogic70 _ _ _ Shared03.fact1743 Shared03.fact803 («conditional_rule.sum-baire» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1435 : T0Space (sp0) :=
  propLogic70 _ _ _ Shared03.fact1755 Shared03.fact826 («conditional_rule.sum-t0» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1436 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact215 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1437 : ¬(T1Space (sp1)) :=
  propLogic68 _ _ _ Shared00.fact222 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1439 : ¬(T2Space (sp1)) :=
  propLogic68 _ _ _ Shared00.fact223 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1440 : TopologyByExample.DSpace (sp1) :=
  propLogic71 _ _ _ Shared00.fact178 Shared03.fact811 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1441 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact226 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1442 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact211 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic68 _ _ _ Shared00.fact134 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact200 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact136 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact142 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1447 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic71 _ _ _ Shared00.fact165 Shared03.fact808 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1448 : ¬(CompactSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact150 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1449 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic69 _ _ _ Shared03.fact817 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1450 : ¬(PrespectralSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact152 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1451 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact145 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact197 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact227 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1454 : ¬(Finite (sp1)) :=
  propLogic68 _ _ _ Shared00.fact182 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1455 : ¬(Countable (sp1)) :=
  propLogic68 _ _ _ Shared00.fact171 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1456 : FirstCountableTopology (sp1) :=
  propLogic71 _ _ _ Shared00.fact191 Shared03.fact813 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1457 : SecondCountableTopology (sp1) :=
  propLogic71 _ _ _ Shared00.fact204 Shared03.fact820 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1458 : BaireSpace (sp1) :=
  propLogic71 _ _ _ Shared00.fact137 Shared03.fact803 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1459 : T0Space (sp1) :=
  propLogic71 _ _ _ Shared00.fact221 Shared03.fact826 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1460 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1461 : ¬(T1Space (sp4)) :=
  propLogic69 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1462 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1463 : ¬(T2Space (sp4)) :=
  propLogic69 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1464 : TopologyByExample.DSpace (sp4) :=
  propLogic71 _ _ _ fact1364 Shared03.fact424 («conditional_rule.sum-d-space» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1465 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic68 _ _ _ fact1366 («conditional_rule.sum-well-filtered» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1466 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic68 _ _ _ fact1368 («conditional_rule.sum-sober» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic69 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1468 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic68 _ _ _ fact1372 («conditional_rule.sum-scott» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1469 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic68 _ _ _ fact1374 («conditional_rule.sum-b-space» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1470 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic68 _ _ _ fact1376 («conditional_rule.sum-c-space» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1471 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic71 _ _ _ fact1378 Shared03.fact213 («conditional_rule.sum-core-compact» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1472 : CompactSpace (sp4) :=
  propLogic71 _ _ _ fact1379 Shared03.fact200 («conditional_rule.sum-compact» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1473 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic68 _ _ _ fact1381 («conditional_rule.sum-locally-compact» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1474 : ¬(PrespectralSpace (sp4)) :=
  propLogic68 _ _ _ fact1383 («conditional_rule.sum-compact-open-basis» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1475 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic68 _ _ _ fact1385 («conditional_rule.sum-coherent» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1476 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic68 _ _ _ fact1387 («conditional_rule.sum-noetherian» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1477 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1478 : ¬(Finite (sp4)) :=
  propLogic69 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1479 : ¬(Countable (sp4)) :=
  propLogic68 _ _ _ fact1392 («conditional_rule.sum-countable» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1480 : FirstCountableTopology (sp4) :=
  propLogic71 _ _ _ fact1394 Shared03.fact434 («conditional_rule.sum-first-countable» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1481 : ¬(SecondCountableTopology (sp4)) :=
  propLogic68 _ _ _ fact1396 («conditional_rule.sum-second-countable» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1482 : BaireSpace (sp4) :=
  propLogic71 _ _ _ fact1398 Shared00.fact642 («conditional_rule.sum-baire» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1483 : T0Space (sp4) :=
  propLogic71 _ _ _ fact1400 Shared03.fact261 («conditional_rule.sum-t0» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1484 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1485 : ¬(T1Space (sp10)) :=
  propLogic69 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1486 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1487 : ¬(T2Space (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1488 : TopologyByExample.DSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact812 Shared03.fact424 («conditional_rule.sum-d-space» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1489 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact832 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1490 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact823 («conditional_rule.sum-sober» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1491 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic69 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1492 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic68 _ _ _ fact1342 («conditional_rule.sum-scott» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1493 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic68 _ _ _ fact1345 («conditional_rule.sum-b-space» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1494 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic68 _ _ _ fact1347 («conditional_rule.sum-c-space» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1495 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact809 Shared03.fact213 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1496 : CompactSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact807 Shared03.fact200 («conditional_rule.sum-compact» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1497 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact818 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1498 : ¬(PrespectralSpace (sp10)) :=
  propLogic68 _ _ _ fact1348 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1499 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact806 («conditional_rule.sum-coherent» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1500 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic68 _ _ _ fact1351 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1501 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1502 : ¬(Finite (sp10)) :=
  propLogic69 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1503 : Countable (sp10) :=
  propLogic71 _ _ _ fact1356 Shared03.fact221 («conditional_rule.sum-countable» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1504 : FirstCountableTopology (sp10) :=
  propLogic71 _ _ _ Shared03.fact814 Shared03.fact434 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1505 : SecondCountableTopology (sp10) :=
  propLogic71 _ _ _ Shared03.fact821 Shared03.fact433 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1506 : BaireSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact804 Shared00.fact642 («conditional_rule.sum-baire» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1507 : T0Space (sp10) :=
  propLogic71 _ _ _ Shared03.fact827 Shared03.fact261 («conditional_rule.sum-t0» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1508 : TopologyByExample.TDSpace (sp2) :=
  propLogic71 _ _ _ Shared01.fact143 Shared03.fact824 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1509 : ¬(T1Space (sp2)) :=
  propLogic68 _ _ _ Shared01.fact147 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1510 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1511 : ¬(T2Space (sp2)) :=
  propLogic68 _ _ _ Shared01.fact148 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1512 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact113 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1513 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact151 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1514 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact139 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1515 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic68 _ _ _ Shared01.fact79 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1516 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1517 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1518 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact87 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1519 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic71 _ _ _ Shared01.fact104 Shared03.fact808 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1520 : ¬(CompactSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact95 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1521 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact817 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1522 : ¬(PrespectralSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact97 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1523 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact90 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1524 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact126 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1525 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1526 : ¬(Finite (sp2)) :=
  propLogic68 _ _ _ Shared01.fact117 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1527 : ¬(Countable (sp2)) :=
  propLogic68 _ _ _ Shared01.fact110 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1528 : FirstCountableTopology (sp2) :=
  propLogic71 _ _ _ Shared01.fact121 Shared03.fact813 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1529 : SecondCountableTopology (sp2) :=
  propLogic71 _ _ _ Shared01.fact134 Shared03.fact820 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1530 : BaireSpace (sp2) :=
  propLogic71 _ _ _ Shared01.fact82 Shared03.fact803 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1531 : T0Space (sp2) :=
  propLogic71 _ _ _ Shared01.fact146 Shared03.fact826 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1532 : TopologyByExample.TDSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact825 Shared03.fact720 («conditional_rule.sum-t-d» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1533 : ¬(T1Space (sp9)) :=
  propLogic69 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1534 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic69 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1535 : ¬(T2Space (sp9)) :=
  propLogic69 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1536 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic69 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1537 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic69 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1538 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic69 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1539 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic68 _ _ _ fact1340 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1540 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic68 _ _ _ fact1342 («conditional_rule.sum-scott» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1541 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic68 _ _ _ fact1345 («conditional_rule.sum-b-space» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1542 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic68 _ _ _ fact1347 («conditional_rule.sum-c-space» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1543 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact809 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1544 : CompactSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact807 Shared03.fact701 («conditional_rule.sum-compact» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1545 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic68 _ _ _ Shared03.fact818 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1546 : ¬(PrespectralSpace (sp9)) :=
  propLogic68 _ _ _ fact1348 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1547 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic68 _ _ _ Shared03.fact806 («conditional_rule.sum-coherent» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1548 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic68 _ _ _ fact1351 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1549 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic69 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1550 : ¬(Finite (sp9)) :=
  propLogic69 _ _ _ Shared03.fact712 («conditional_rule.sum-finite» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1551 : Countable (sp9) :=
  propLogic71 _ _ _ fact1356 Shared03.fact710 («conditional_rule.sum-countable» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1552 : FirstCountableTopology (sp9) :=
  propLogic71 _ _ _ Shared03.fact814 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1553 : SecondCountableTopology (sp9) :=
  propLogic71 _ _ _ Shared03.fact821 Shared03.fact716 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1554 : BaireSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact804 Shared03.fact697 («conditional_rule.sum-baire» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1555 : T0Space (sp9) :=
  propLogic71 _ _ _ Shared03.fact827 Shared03.fact717 («conditional_rule.sum-t0» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : TopologyByExample.TDSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact824 Shared03.fact366 («conditional_rule.sum-t-d» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1557 : T1Space (sp34) :=
  propLogic70 _ _ _ Shared03.fact810 Shared01.fact872 («conditional_rule.sum-t1» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1558 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic29 _ _ _ fact1401 («conditional_rule.sum-kc-space» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1559 : ¬(T2Space (sp34)) :=
  propLogic29 _ _ _ fact1402 («conditional_rule.sum-t2» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1560 : TopologyByExample.DSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact811 Shared03.fact330 («conditional_rule.sum-d-space» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1561 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact831 («conditional_rule.sum-well-filtered» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1562 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact822 («conditional_rule.sum-sober» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1563 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic29 _ _ _ fact1339 («conditional_rule.sum-alexandrov» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1564 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic29 _ _ _ fact1341 («conditional_rule.sum-scott» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1565 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic29 _ _ _ fact1344 («conditional_rule.sum-b-space» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1566 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic29 _ _ _ fact1346 («conditional_rule.sum-c-space» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1567 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact808 Shared03.fact313 («conditional_rule.sum-core-compact» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1568 : ¬(CompactSpace (sp34)) :=
  propLogic29 _ _ _ fact1349 («conditional_rule.sum-compact» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1569 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact817 («conditional_rule.sum-locally-compact» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1570 : ¬(PrespectralSpace (sp34)) :=
  propLogic29 _ _ _ fact1343 («conditional_rule.sum-compact-open-basis» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1571 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact805 («conditional_rule.sum-coherent» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1572 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic29 _ _ _ fact1350 («conditional_rule.sum-noetherian» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1573 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic29 _ _ _ fact1406 («conditional_rule.sum-zero-dimensional» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1574 : ¬(Finite (sp34)) :=
  propLogic29 _ _ _ fact1354 («conditional_rule.sum-finite» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1575 : ¬(Countable (sp34)) :=
  propLogic31 _ _ _ Shared03.fact326 («conditional_rule.sum-countable» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1576 : FirstCountableTopology (sp34) :=
  propLogic70 _ _ _ Shared03.fact813 Shared02.fact1844 («conditional_rule.sum-first-countable» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1577 : SecondCountableTopology (sp34) :=
  propLogic70 _ _ _ Shared03.fact820 Shared02.fact1847 («conditional_rule.sum-second-countable» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1578 : BaireSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact803 Shared01.fact840 («conditional_rule.sum-baire» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1579 : T0Space (sp34) :=
  propLogic70 _ _ _ Shared03.fact826 Shared03.fact373 («conditional_rule.sum-t0» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1580 : T1Space TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1581 : TopologyByExample.TDSpace TopologyByExample.ConvergentRows.Point :=
  propLogic1 _ _ fact1580 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1582 : SecondCountableTopology TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1583 : FirstCountableTopology TopologyByExample.ConvergentRows.Point :=
  propLogic1 _ _ fact1582 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1584 : CompactSpace TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1585 : WeaklyLocallyCompactSpace TopologyByExample.ConvergentRows.Point :=
  propLogic0 _ _ fact1584 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1586 : ¬(LocallyCompactSpace TopologyByExample.ConvergentRows.Point) := TopologyByExample.ConvergentRows.not_locallyCompactSpace
private theorem fact1587 : ¬(RegularSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic60 _ _ _ fact1585 fact1586 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1588 : ¬(T2Space TopologyByExample.ConvergentRows.Point) :=
  propLogic60 _ _ _ fact1585 fact1587 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1589 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic36 _ _ _ fact1583 fact1588 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1590 : ¬(TopologyByExample.KCSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic2 _ _ fact1589 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1591 : TopologyByExample.DSpace TopologyByExample.ConvergentRows.Point :=
  propLogic1 _ _ fact1580 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1592 : T0Space TopologyByExample.ConvergentRows.Point :=
  propLogic1 _ _ fact1580 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1593 : PreirreducibleSpace TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1594 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic49 _ _ _ fact1584 fact1586 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1595 : ¬(DiscreteTopology TopologyByExample.ConvergentRows.Point) :=
  propLogic9 _ _ fact1594 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1596 : ¬(Subsingleton TopologyByExample.ConvergentRows.Point) :=
  propLogic9 _ _ fact1595 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1597 : ¬(TopologyByExample.SoberSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic112 _ _ _ _ fact1593 fact1580 fact1596 (fun _ _ _ ↦ «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic152 _ _ _ _ fact1592 fact1583 fact1597 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1599 : ¬(AlexandrovDiscrete TopologyByExample.ConvergentRows.Point) :=
  propLogic2 _ _ fact1586 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1600 : Countable TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ConvergentRows.Point) :=
  propLogic116 _ _ _ _ fact1600 fact1583 fact1586 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1602 : ¬(TopologyByExample.CSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic2 _ _ fact1586 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1603 : ¬(TopologyByExample.BSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic2 _ _ fact1602 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1604 : TopologyByExample.CoherentSpace TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1605 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic153 _ _ _ _ _ fact1583 fact1604 fact1591 fact1586 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1606 : ¬(PrespectralSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic2 _ _ fact1586 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1607 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic9 _ _ fact1606 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1608 : LocallyConnectedSpace TopologyByExample.ConvergentRows.Point :=
  propLogic0 _ _ fact1593 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1609 : ¬(ZeroDimensionalSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic11 _ _ _ fact1608 fact1599 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1610 : ¬(Finite TopologyByExample.ConvergentRows.Point) :=
  propLogic9 _ _ fact1599 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1611 : ¬(BaireSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic154 _ _ _ _ _ fact1580 fact1583 fact1604 fact1588 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1612 : T1Space (sp7) :=
  propLogic71 _ _ _ Shared02.fact1538 Shared02.fact26 («conditional_rule.sum-t1» (X := (sp46)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1613 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic69 _ _ _ Shared02.fact31 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1614 : ¬(T2Space (sp7)) :=
  propLogic69 _ _ _ Shared02.fact41 («conditional_rule.sum-t2» (X := (sp46)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1615 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic69 _ _ _ Shared02.fact43 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1616 : TopologyByExample.TDSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact510 fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1617 : T1Space (sp50) :=
  propLogic70 _ _ _ Shared03.fact497 fact240 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1618 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact503 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1619 : ¬(T2Space (sp50)) :=
  propLogic29 _ _ _ Shared03.fact513 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1620 : TopologyByExample.DSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact498 fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1621 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact515 fact857 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1622 : TopologyByExample.SoberSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact509 fact859 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1623 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic29 _ _ _ Shared03.fact470 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1624 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact507 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1625 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact473 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1626 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact483 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1627 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact495 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1628 : CompactSpace (sp50) :=
  propLogic70 _ _ _ Shared03.fact492 fact263 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1629 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact469 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1630 : ¬(PrespectralSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact472 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1631 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1632 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact506 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1633 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact516 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1634 : ¬(Finite (sp50)) :=
  propLogic29 _ _ _ Shared03.fact501 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1635 : ¬(Countable (sp50)) :=
  propLogic31 _ _ _ fact283 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1636 : FirstCountableTopology (sp50) :=
  propLogic70 _ _ _ Shared03.fact502 fact285 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1637 : ¬(SecondCountableTopology (sp50)) :=
  propLogic31 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1638 : ¬(BaireSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact482 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1639 : T0Space (sp50) :=
  propLogic70 _ _ _ Shared03.fact512 fact289 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1640 : TopologyByExample.TDSpace (sp21) :=
  propLogic70 _ _ _ Shared02.fact647 fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1641 : T1Space (sp21) :=
  propLogic70 _ _ _ Shared02.fact628 fact240 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1642 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact637 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1643 : ¬(T2Space (sp21)) :=
  propLogic29 _ _ _ Shared02.fact651 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1644 : TopologyByExample.DSpace (sp21) :=
  propLogic70 _ _ _ Shared02.fact629 fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1645 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic70 _ _ _ Shared02.fact653 fact857 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1646 : TopologyByExample.SoberSpace (sp21) :=
  propLogic70 _ _ _ Shared02.fact646 fact859 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1647 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic29 _ _ _ Shared02.fact599 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1648 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact642 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1649 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact603 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1650 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact606 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1651 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact623 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1652 : CompactSpace (sp21) :=
  propLogic70 _ _ _ Shared02.fact619 fact263 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1653 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1654 : ¬(PrespectralSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact602 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1655 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact618 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1656 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact641 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1657 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic29 _ _ _ Shared02.fact654 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1658 : ¬(Finite (sp21)) :=
  propLogic29 _ _ _ Shared02.fact633 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1659 : ¬(Countable (sp21)) :=
  propLogic31 _ _ _ fact283 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1660 : FirstCountableTopology (sp21) :=
  propLogic70 _ _ _ Shared02.fact635 fact285 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1661 : ¬(SecondCountableTopology (sp21)) :=
  propLogic31 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1662 : BaireSpace (sp21) :=
  propLogic70 _ _ _ Shared02.fact605 fact877 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1663 : T0Space (sp21) :=
  propLogic70 _ _ _ Shared02.fact650 fact289 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1664 : TopologyByExample.TDSpace (sp47) :=
  propLogic70 _ _ _ fact1581 fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1665 : T1Space (sp47) :=
  propLogic70 _ _ _ fact1580 fact240 («conditional_rule.sum-t1» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1666 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic29 _ _ _ fact1590 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1667 : ¬(T2Space (sp47)) :=
  propLogic29 _ _ _ fact1588 («conditional_rule.sum-t2» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1668 : TopologyByExample.DSpace (sp47) :=
  propLogic70 _ _ _ fact1591 fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1669 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic29 _ _ _ fact1598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1670 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic29 _ _ _ fact1597 («conditional_rule.sum-sober» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1671 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic29 _ _ _ fact1599 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1672 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic29 _ _ _ fact1601 («conditional_rule.sum-scott» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1673 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic29 _ _ _ fact1603 («conditional_rule.sum-b-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1674 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic29 _ _ _ fact1602 («conditional_rule.sum-c-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1675 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic29 _ _ _ fact1605 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1676 : CompactSpace (sp47) :=
  propLogic70 _ _ _ fact1584 fact263 («conditional_rule.sum-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1677 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic29 _ _ _ fact1586 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1678 : ¬(PrespectralSpace (sp47)) :=
  propLogic29 _ _ _ fact1606 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1679 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic70 _ _ _ fact1604 fact354 («conditional_rule.sum-coherent» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1680 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic29 _ _ _ fact1607 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1681 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic29 _ _ _ fact1609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1682 : ¬(Finite (sp47)) :=
  propLogic29 _ _ _ fact1610 («conditional_rule.sum-finite» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1683 : ¬(Countable (sp47)) :=
  propLogic31 _ _ _ fact283 («conditional_rule.sum-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1684 : FirstCountableTopology (sp47) :=
  propLogic70 _ _ _ fact1583 fact285 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1685 : ¬(SecondCountableTopology (sp47)) :=
  propLogic31 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1686 : ¬(BaireSpace (sp47)) :=
  propLogic29 _ _ _ fact1611 («conditional_rule.sum-baire» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1687 : T0Space (sp47) :=
  propLogic70 _ _ _ fact1592 fact289 («conditional_rule.sum-t0» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1688 : TopologyByExample.TDSpace (sp65) :=
  propLogic70 _ _ _ fact1581 Shared03.fact1864 («conditional_rule.sum-t-d» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1689 : T1Space (sp65) :=
  propLogic70 _ _ _ fact1580 Shared03.fact1858 («conditional_rule.sum-t1» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1690 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic29 _ _ _ fact1590 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1691 : ¬(T2Space (sp65)) :=
  propLogic29 _ _ _ fact1588 («conditional_rule.sum-t2» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1692 : TopologyByExample.DSpace (sp65) :=
  propLogic70 _ _ _ fact1591 Shared03.fact1859 («conditional_rule.sum-d-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1693 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic29 _ _ _ fact1598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1694 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic29 _ _ _ fact1597 («conditional_rule.sum-sober» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1695 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic29 _ _ _ fact1599 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1696 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic29 _ _ _ fact1601 («conditional_rule.sum-scott» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1697 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic29 _ _ _ fact1603 («conditional_rule.sum-b-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1698 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic29 _ _ _ fact1602 («conditional_rule.sum-c-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1699 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic29 _ _ _ fact1605 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1700 : CompactSpace (sp65) :=
  propLogic70 _ _ _ fact1584 Shared03.fact1853 («conditional_rule.sum-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1701 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic29 _ _ _ fact1586 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1702 : ¬(PrespectralSpace (sp65)) :=
  propLogic29 _ _ _ fact1606 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1703 : TopologyByExample.CoherentSpace unitInterval :=
  propLogic1 _ _ Shared03.fact1862 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (unitInterval)))
private theorem fact1704 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic70 _ _ _ fact1604 fact1703 («conditional_rule.sum-coherent» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1705 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic29 _ _ _ fact1607 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1706 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic29 _ _ _ fact1609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1707 : ¬(Finite (sp65)) :=
  propLogic29 _ _ _ fact1610 («conditional_rule.sum-finite» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1708 : ¬(Countable (sp65)) :=
  propLogic31 _ _ _ Shared03.fact1855 («conditional_rule.sum-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1709 : FirstCountableTopology (sp65) :=
  propLogic70 _ _ _ fact1583 Shared03.fact1861 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1710 : SecondCountableTopology (sp65) :=
  propLogic70 _ _ _ fact1582 Shared03.fact1863 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1711 : ¬(BaireSpace (sp65)) :=
  propLogic29 _ _ _ fact1611 («conditional_rule.sum-baire» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1712 : T0Space (sp65) :=
  propLogic70 _ _ _ fact1592 Shared03.fact1865 («conditional_rule.sum-t0» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1713 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact681 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1714 : ¬(T1Space (sp14)) :=
  propLogic31 _ _ _ Shared02.fact675 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1715 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact677 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1716 : ¬(T2Space (sp14)) :=
  propLogic31 _ _ _ Shared02.fact682 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1717 : TopologyByExample.DSpace (sp14) :=
  propLogic70 _ _ _ Shared00.fact1653 Shared02.fact670 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1718 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic70 _ _ _ Shared00.fact1656 Shared02.fact656 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1719 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact657 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1720 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic31 _ _ _ Shared02.fact659 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1721 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic70 _ _ _ Shared00.fact1654 Shared02.fact679 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1722 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact662 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1723 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact661 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1724 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact667 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1725 : ¬(CompactSpace (sp14)) :=
  propLogic29 _ _ _ Shared00.fact1650 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1726 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact660 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1727 : ¬(PrespectralSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact666 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1728 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic70 _ _ _ Shared00.fact1649 Shared02.fact664 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1729 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact678 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1730 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic31 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1731 : ¬(Finite (sp14)) :=
  propLogic31 _ _ _ Shared02.fact671 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1732 : ¬(Countable (sp14)) :=
  propLogic29 _ _ _ Shared00.fact1652 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1733 : ¬(FirstCountableTopology (sp14)) :=
  propLogic31 _ _ _ Shared02.fact658 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1734 : ¬(SecondCountableTopology (sp14)) :=
  propLogic31 _ _ _ Shared02.fact680 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1735 : ¬(BaireSpace (sp14)) :=
  propLogic29 _ _ _ Shared00.fact1647 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1736 : T0Space (sp14) :=
  propLogic70 _ _ _ Shared00.fact1655 Shared02.fact655 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1737 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact681 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1738 : ¬(T1Space (sp5)) :=
  propLogic31 _ _ _ Shared02.fact675 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1739 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact677 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1740 : ¬(T2Space (sp5)) :=
  propLogic31 _ _ _ Shared02.fact682 («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1741 : TopologyByExample.DSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact1409 Shared02.fact670 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1742 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact1415 Shared02.fact656 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1743 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact657 («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1744 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic31 _ _ _ Shared02.fact659 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1745 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact1411 Shared02.fact679 («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1746 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact662 («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1747 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact661 («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1748 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact667 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1749 : ¬(CompactSpace (sp5)) :=
  propLogic29 _ _ _ Shared01.fact1405 («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1750 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact660 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1751 : ¬(PrespectralSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact666 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1752 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact1403 Shared02.fact664 («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1753 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact678 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1754 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic31 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1755 : ¬(Finite (sp5)) :=
  propLogic31 _ _ _ Shared02.fact671 («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1756 : ¬(Countable (sp5)) :=
  propLogic29 _ _ _ Shared01.fact1407 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1757 : ¬(FirstCountableTopology (sp5)) :=
  propLogic31 _ _ _ Shared02.fact658 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1758 : ¬(SecondCountableTopology (sp5)) :=
  propLogic31 _ _ _ Shared02.fact680 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1759 : BaireSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact1401 Shared02.fact663 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1760 : T0Space (sp5) :=
  propLogic70 _ _ _ Shared01.fact1413 Shared02.fact655 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1761 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact681 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1762 : ¬(T1Space (sp6)) :=
  propLogic31 _ _ _ Shared02.fact675 («conditional_rule.sum-t1» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1763 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact677 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1764 : ¬(T2Space (sp6)) :=
  propLogic31 _ _ _ Shared02.fact682 («conditional_rule.sum-t2» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1765 : TopologyByExample.DSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact1721 Shared02.fact670 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1766 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact1724 Shared02.fact656 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1767 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact657 («conditional_rule.sum-sober» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1768 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic31 _ _ _ Shared02.fact659 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1769 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact1722 Shared02.fact679 («conditional_rule.sum-scott» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1770 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact662 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1771 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact661 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1772 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact667 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1773 : CompactSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact1719 Shared02.fact665 («conditional_rule.sum-compact» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1774 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact660 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1775 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact666 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1776 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic70 _ _ _ Shared01.fact1718 Shared02.fact664 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1777 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact678 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1778 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic31 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1779 : ¬(Finite (sp6)) :=
  propLogic31 _ _ _ Shared02.fact671 («conditional_rule.sum-finite» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1780 : ¬(Countable (sp6)) :=
  propLogic29 _ _ _ Shared01.fact1720 («conditional_rule.sum-countable» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1781 : ¬(FirstCountableTopology (sp6)) :=
  propLogic31 _ _ _ Shared02.fact658 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1782 : ¬(SecondCountableTopology (sp6)) :=
  propLogic31 _ _ _ Shared02.fact680 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1783 : ¬(BaireSpace (sp6)) :=
  propLogic29 _ _ _ Shared01.fact1717 («conditional_rule.sum-baire» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1784 : T0Space (sp6) :=
  propLogic70 _ _ _ Shared01.fact1723 Shared02.fact655 («conditional_rule.sum-t0» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1785 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact681 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1786 : ¬(T1Space (sp19)) :=
  propLogic29 _ _ _ Shared02.fact675 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1787 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact677 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1788 : ¬(T2Space (sp19)) :=
  propLogic29 _ _ _ Shared02.fact682 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1789 : TopologyByExample.DSpace (sp19) :=
  propLogic70 _ _ _ Shared02.fact670 Shared02.fact764 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1790 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic70 _ _ _ Shared02.fact656 Shared02.fact806 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1791 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact657 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1792 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic29 _ _ _ Shared02.fact659 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1793 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic70 _ _ _ Shared02.fact679 Shared02.fact783 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1794 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact662 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1795 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact661 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1796 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact667 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1797 : CompactSpace (sp19) :=
  propLogic70 _ _ _ Shared02.fact665 Shared02.fact752 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1798 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact660 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1799 : ¬(PrespectralSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1800 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic70 _ _ _ Shared02.fact664 Shared02.fact749 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1801 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact678 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1802 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1803 : ¬(Finite (sp19)) :=
  propLogic29 _ _ _ Shared02.fact671 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1804 : ¬(Countable (sp19)) :=
  propLogic31 _ _ _ Shared02.fact763 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1805 : ¬(FirstCountableTopology (sp19)) :=
  propLogic29 _ _ _ Shared02.fact658 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1806 : ¬(SecondCountableTopology (sp19)) :=
  propLogic29 _ _ _ Shared02.fact680 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1807 : BaireSpace (sp19) :=
  propLogic70 _ _ _ Shared02.fact663 Shared02.fact745 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1808 : T0Space (sp19) :=
  propLogic70 _ _ _ Shared02.fact655 Shared02.fact797 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
-- 10000000000111000000000: sum(telophase, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared00.fact384, Shared00.fact1804, fact0, fact1, Shared00.fact354, Shared00.fact394, Shared00.fact379, Shared00.fact312, Shared00.fact373, Shared00.fact321, Shared00.fact325, Shared00.fact345, Shared00.fact333, fact2, Shared00.fact336, Shared00.fact328, Shared00.fact368, fact3, Shared00.fact359, Shared00.fact351, Shared00.fact362, Shared00.fact376, fact4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (14337 : Nat).testBit i.val) :=
  Core.mk_realises 14337 (dec_true Shared00.fact384) (dec_false Shared00.fact1804) (dec_false fact0) (dec_false fact1) (dec_false Shared00.fact354) (dec_false Shared00.fact394) (dec_false Shared00.fact379) (dec_false Shared00.fact312) (dec_false Shared00.fact373) (dec_false Shared00.fact321) (dec_false Shared00.fact325) (dec_true Shared00.fact345) (dec_true Shared00.fact333) (dec_true fact2) (dec_false Shared00.fact336) (dec_false Shared00.fact328) (dec_false Shared00.fact368) (dec_false fact3) (dec_false Shared00.fact359) (dec_false Shared00.fact351) (dec_false Shared00.fact362) (dec_false Shared00.fact376) (dec_false fact4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared00.fact389, realises36⟩
-- 10000000000101010000000: sum(plane, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (43009 : Nat).testBit i.val) :=
  Core.mk_realises 43009 (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_true fact16) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_true fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43009 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact28, realises91⟩
-- 10000000000111110000000: sum(either-or, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (63489 : Nat).testBit i.val) :=
  Core.mk_realises 63489 (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63489 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact52, realises115⟩
-- 10000000000111111000000: product(cofinite-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact1198, Shared03.fact1200, Shared03.fact1192, Shared03.fact1202, Shared03.fact1187, Shared03.fact1203, Shared03.fact1197, Shared03.fact1171, Shared03.fact1195, Shared03.fact1174, Shared03.fact1176, Shared03.fact1182, Shared03.fact1180, Shared03.fact1193, Shared03.fact1181, Shared03.fact1178, Shared03.fact1177, Shared03.fact1206, Shared03.fact1189, Shared03.fact1186, Shared03.fact1190, Shared03.fact1196, Shared03.fact1175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true Shared03.fact1198) (dec_false Shared03.fact1200) (dec_false Shared03.fact1192) (dec_false Shared03.fact1202) (dec_false Shared03.fact1187) (dec_false Shared03.fact1203) (dec_false Shared03.fact1197) (dec_false Shared03.fact1171) (dec_false Shared03.fact1195) (dec_false Shared03.fact1174) (dec_false Shared03.fact1176) (dec_true Shared03.fact1182) (dec_true Shared03.fact1180) (dec_true Shared03.fact1193) (dec_true Shared03.fact1181) (dec_true Shared03.fact1178) (dec_true Shared03.fact1177) (dec_false Shared03.fact1206) (dec_false Shared03.fact1189) (dec_false Shared03.fact1186) (dec_false Shared03.fact1190) (dec_false Shared03.fact1196) (dec_false Shared03.fact1175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1199, realises123⟩
-- 10001000000111111000000: open-extension(product(cofinite-naturals, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) := ⟨fact54, fact58, fact59, fact60, fact62, fact64, fact66, fact68, fact70, fact72, fact74, fact76, fact77, fact79, fact81, fact84, fact85, fact86, fact88, fact90, fact92, fact94, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) = (fun i ↦ (129041 : Nat).testBit i.val) :=
  Core.mk_realises 129041 (dec_true fact54) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_true fact62) (dec_false fact64) (dec_false fact66) (dec_false fact68) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_true fact76) (dec_true fact77) (dec_true fact79) (dec_true fact81) (dec_true fact84) (dec_true fact85) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))), inferInstance, fact98, realises125⟩
-- 11001000000111111000000: product(cofinite-naturals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (T1Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) := ⟨fact53, fact99, fact100, fact101, fact61, fact63, fact65, fact67, fact69, fact71, fact73, fact75, fact102, fact78, fact80, fact83, fact82, fact103, fact87, fact89, fact91, fact93, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)) = (fun i ↦ (129043 : Nat).testBit i.val) :=
  Core.mk_realises 129043 (dec_true fact53) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_true fact61) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_true fact75) (dec_true fact102) (dec_true fact78) (dec_true fact80) (dec_true fact83) (dec_true fact82) (dec_false fact103) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (CofiniteTopology ℝ)), inferInstance, fact97, realises126⟩
-- 11001000000101100001000: sum(discrete-naturals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (TopologyByExample.TDSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550931 : Nat).testBit i.val) :=
  Core.mk_realises 550931 (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550931 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact127, realises160⟩
-- 11001000000101110001000: sum(discrete-naturals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583699 : Nat).testBit i.val) :=
  Core.mk_realises 583699 (dec_true fact128) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583699 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact151, realises199⟩
-- 11001000000111110001000: sum(almost-disjoint-noetherian-nat, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) := ⟨fact154, fact155, fact156, fact157, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact167, fact169, fact172, fact176, fact178, fact180, fact181, fact182, fact184, fact185, fact186, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))) = (fun i ↦ (587795 : Nat).testBit i.val) :=
  Core.mk_realises 587795 (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact167) (dec_true fact169) (dec_true fact172) (dec_true fact176) (dec_true fact178) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587795 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))), inferInstance, fact189, realises204⟩
-- 00000000111101100000100: sum(nat-top-scott, sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness251 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact190, fact191, fact192, fact193, fact195, fact197, fact199, fact200, fact202, fact204, fact206, fact208, fact210, fact212, fact214, fact216, fact218, fact219, fact220, fact222, fact224, fact226, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises251 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  Core.mk_realises 1076992 (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_true fact202) (dec_true fact204) (dec_true fact206) (dec_true fact208) (dec_false fact210) (dec_true fact212) (dec_true fact214) (dec_false fact216) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact222) (dec_true fact224) (dec_false fact226) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact230, realises251⟩
-- 10000001111101100000100: sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness252 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact231, fact232, fact233, fact234, fact194, fact196, fact198, fact235, fact201, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact217, fact236, fact237, fact221, fact223, fact225, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises252 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  Core.mk_realises 1077121 (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_true fact235) (dec_true fact201) (dec_true fact203) (dec_true fact205) (dec_true fact207) (dec_false fact209) (dec_true fact211) (dec_true fact213) (dec_false fact215) (dec_false fact217) (dec_false fact236) (dec_false fact237) (dec_false fact221) (dec_true fact223) (dec_false fact225) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact229, realises252⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact242, fact243, fact244, fact245, fact247, fact248, fact249, fact255, fact257, fact260, fact261, fact268, fact269, fact270, fact275, fact276, fact280, fact281, fact282, fact284, fact286, fact287, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact255) (dec_false fact257) (dec_false fact260) (dec_false fact261) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact275) (dec_false fact276) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact284) (dec_true fact286) (dec_false fact287) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact290, realises257⟩
-- 00000000111101110000100: sum(nat-top-scott, sum(discrete-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness303 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact291, fact292, fact293, fact294, fact296, fact298, fact300, fact301, fact303, fact305, fact307, fact309, fact311, fact313, fact315, fact317, fact319, fact320, fact321, fact323, fact325, fact327, fact329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises303 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  Core.mk_realises 1109760 (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact296) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_true fact303) (dec_true fact305) (dec_true fact307) (dec_true fact309) (dec_false fact311) (dec_true fact313) (dec_true fact315) (dec_true fact317) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact323) (dec_true fact325) (dec_false fact327) (dec_false fact329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact331, realises303⟩
-- 10000001111101110000100: sum(discrete-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness304 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact332, fact333, fact334, fact335, fact295, fact297, fact299, fact336, fact302, fact304, fact306, fact308, fact310, fact312, fact314, fact316, fact318, fact337, fact338, fact322, fact324, fact326, fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises304 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  Core.mk_realises 1109889 (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact295) (dec_false fact297) (dec_false fact299) (dec_true fact336) (dec_true fact302) (dec_true fact304) (dec_true fact306) (dec_true fact308) (dec_false fact310) (dec_true fact312) (dec_true fact314) (dec_true fact316) (dec_false fact318) (dec_false fact337) (dec_false fact338) (dec_false fact322) (dec_true fact324) (dec_false fact326) (dec_false fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact330, realises304⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_true fact351) (dec_true fact352) (dec_true fact353) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact363, realises309⟩
-- 11001000000101100000110: sum(cofinite-naturals, product(discrete-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness359 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact365, fact367, fact368, fact369, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact379, fact383, fact385, fact387, fact389, fact391, fact392, fact393, fact395, fact397, fact399, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises359 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  Core.mk_realises 3172371 (dec_true fact365) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact379) (dec_false fact383) (dec_true fact385) (dec_true fact387) (dec_false fact389) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact395) (dec_true fact397) (dec_true fact399) (dec_false fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact402, realises359⟩
-- 11001000000101100001110: sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness438 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact404, fact406, fact407, fact408, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact418, fact420, fact422, fact424, fact426, fact428, fact429, fact430, fact432, fact434, fact436, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises438 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  Core.mk_realises 3696659 (dec_true fact404) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact418) (dec_false fact420) (dec_true fact422) (dec_true fact424) (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact432) (dec_true fact434) (dec_true fact436) (dec_false fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow438 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact439, realises438⟩
-- 11001000000101110001110: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness472 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises472 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  Core.mk_realises 3729427 (dec_true fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_true fact460) (dec_true fact461) (dec_false fact462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow472 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact463, realises472⟩
-- 11001000000111110001110: sum(cofinite-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness482 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) := ⟨fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact487, fact490, fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises482 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  Core.mk_realises 3733523 (dec_true fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_true fact476) (dec_true fact477) (dec_true fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_true fact487) (dec_true fact490) (dec_false fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow482 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact492, realises482⟩
-- 10001000000101000000001: closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness529 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared03.fact371, Shared03.fact379, Shared03.fact348, Shared03.fact380, Shared03.fact337, Shared03.fact383, Shared03.fact365, Shared03.fact282, Shared03.fact356, Shared03.fact291, Shared03.fact297, Shared03.fact323, Shared03.fact306, fact494, Shared03.fact309, Shared03.fact303, Shared03.fact352, Shared03.fact384, Shared03.fact341, Shared03.fact328, Shared03.fact345, Shared03.fact360, Shared03.fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises529 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  Core.mk_realises 4204561 (dec_true Shared03.fact371) (dec_false Shared03.fact379) (dec_false Shared03.fact348) (dec_false Shared03.fact380) (dec_true Shared03.fact337) (dec_false Shared03.fact383) (dec_false Shared03.fact365) (dec_false Shared03.fact282) (dec_false Shared03.fact356) (dec_false Shared03.fact291) (dec_false Shared03.fact297) (dec_true Shared03.fact323) (dec_false Shared03.fact306) (dec_true fact494) (dec_false Shared03.fact309) (dec_false Shared03.fact303) (dec_false Shared03.fact352) (dec_false Shared03.fact384) (dec_false Shared03.fact341) (dec_false Shared03.fact328) (dec_false Shared03.fact345) (dec_false Shared03.fact360) (dec_true Shared03.fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow529 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, Shared03.fact378, realises529⟩
-- 11001000000101000000001: sum(plane, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness530 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact370, fact495, fact496, fact497, Shared03.fact336, Shared03.fact382, Shared03.fact364, Shared03.fact281, Shared03.fact355, Shared03.fact290, Shared03.fact296, Shared03.fact322, Shared03.fact305, fact493, Shared03.fact308, Shared03.fact302, Shared03.fact351, fact498, Shared03.fact340, Shared03.fact327, Shared03.fact344, Shared03.fact359, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises530 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  Core.mk_realises 4204563 (dec_true Shared03.fact370) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_true Shared03.fact336) (dec_false Shared03.fact382) (dec_false Shared03.fact364) (dec_false Shared03.fact281) (dec_false Shared03.fact355) (dec_false Shared03.fact290) (dec_false Shared03.fact296) (dec_true Shared03.fact322) (dec_false Shared03.fact305) (dec_true fact493) (dec_false Shared03.fact308) (dec_false Shared03.fact302) (dec_false Shared03.fact351) (dec_false fact498) (dec_false Shared03.fact340) (dec_false Shared03.fact327) (dec_false Shared03.fact344) (dec_false Shared03.fact359) (dec_true fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow530 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared03.fact377, realises530⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared00.fact385, Shared00.fact391, Shared00.fact366, Shared00.fact392, Shared00.fact355, Shared00.fact395, Shared00.fact380, Shared00.fact313, Shared00.fact374, Shared00.fact322, Shared00.fact326, Shared00.fact346, Shared00.fact334, fact500, Shared00.fact337, Shared00.fact329, Shared00.fact369, Shared00.fact396, Shared00.fact360, Shared00.fact352, Shared00.fact363, Shared00.fact377, Shared00.fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true Shared00.fact385) (dec_false Shared00.fact391) (dec_false Shared00.fact366) (dec_false Shared00.fact392) (dec_false Shared00.fact355) (dec_false Shared00.fact395) (dec_false Shared00.fact380) (dec_false Shared00.fact313) (dec_false Shared00.fact374) (dec_false Shared00.fact322) (dec_false Shared00.fact326) (dec_true Shared00.fact346) (dec_true Shared00.fact334) (dec_true fact500) (dec_false Shared00.fact337) (dec_false Shared00.fact329) (dec_false Shared00.fact369) (dec_false Shared00.fact396) (dec_false Shared00.fact360) (dec_false Shared00.fact352) (dec_false Shared00.fact363) (dec_false Shared00.fact377) (dec_true Shared00.fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared00.fact390, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared03.fact1809, Shared03.fact1814, fact501, fact502, Shared03.fact1806, fact503, fact504, fact505, fact506, fact507, fact508, Shared03.fact1800, Shared03.fact1797, fact509, fact510, fact511, fact512, fact513, fact514, Shared03.fact1802, fact515, fact516, Shared03.fact1794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false Shared03.fact1809) (dec_false Shared03.fact1814) (dec_false fact501) (dec_false fact502) (dec_true Shared03.fact1806) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true Shared03.fact1800) (dec_true Shared03.fact1797) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false Shared03.fact1802) (dec_false fact515) (dec_false fact516) (dec_true Shared03.fact1794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, Shared03.fact1811, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_true fact529) (dec_true fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact540, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared03.fact1220, Shared03.fact1223, Shared03.fact1217, Shared03.fact1224, Shared03.fact1215, Shared03.fact1225, Shared03.fact1219, fact542, fact543, fact544, fact545, Shared03.fact1212, Shared03.fact1210, Shared03.fact1218, Shared03.fact1211, Shared03.fact1209, fact546, Shared03.fact1226, fact547, Shared03.fact1213, Shared03.fact1216, fact548, Shared03.fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true Shared03.fact1220) (dec_false Shared03.fact1223) (dec_false Shared03.fact1217) (dec_false Shared03.fact1224) (dec_true Shared03.fact1215) (dec_false Shared03.fact1225) (dec_false Shared03.fact1219) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true Shared03.fact1212) (dec_true Shared03.fact1210) (dec_true Shared03.fact1218) (dec_true Shared03.fact1211) (dec_false Shared03.fact1209) (dec_false fact546) (dec_false Shared03.fact1226) (dec_false fact547) (dec_false Shared03.fact1213) (dec_false Shared03.fact1216) (dec_false fact548) (dec_true Shared03.fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact1221, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared03.fact369, Shared02.fact1236, Shared02.fact1223, Shared02.fact1237, Shared03.fact335, Shared03.fact381, Shared03.fact363, Shared02.fact1201, Shared02.fact1226, Shared02.fact1202, Shared02.fact1205, Shared03.fact321, Shared02.fact1208, Shared02.fact1224, Shared02.fact1211, Shared03.fact301, Shared02.fact1225, Shared02.fact1239, Shared02.fact1220, Shared02.fact1215, Shared03.fact343, Shared03.fact358, Shared02.fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true Shared03.fact369) (dec_true Shared02.fact1236) (dec_false Shared02.fact1223) (dec_false Shared02.fact1237) (dec_true Shared03.fact335) (dec_false Shared03.fact381) (dec_false Shared03.fact363) (dec_false Shared02.fact1201) (dec_false Shared02.fact1226) (dec_false Shared02.fact1202) (dec_false Shared02.fact1205) (dec_true Shared03.fact321) (dec_true Shared02.fact1208) (dec_true Shared02.fact1224) (dec_true Shared02.fact1211) (dec_false Shared03.fact301) (dec_false Shared02.fact1225) (dec_false Shared02.fact1239) (dec_false Shared02.fact1220) (dec_false Shared02.fact1215) (dec_false Shared03.fact343) (dec_false Shared03.fact358) (dec_true Shared02.fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact376, realises569⟩
-- 10000000000101010000001: closed-extension(sum(plane, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness610 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact549, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises610 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  Core.mk_realises 4237313 (dec_true fact549) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_true fact565) (dec_false fact566) (dec_true fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow610 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact575, realises610⟩
-- 00001000000101010000001: sum(plane, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness611 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises611 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  Core.mk_realises 4237328 (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_false fact588) (dec_true fact589) (dec_false fact590) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow611 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact599, realises611⟩
-- 10001000000101010000001: sum(plane, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness612 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises612 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  Core.mk_realises 4237329 (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_true fact613) (dec_false fact614) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow612 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact623, realises612⟩
-- 11001000000101010000001: sum(plane, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness613 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) := ⟨fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises613 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  Core.mk_realises 4237331 (dec_true fact624) (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_false fact636) (dec_true fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow613 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact647, realises613⟩
-- 10001000000111010000001: open-extension(sum(plane, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness625 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact648, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises625 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  Core.mk_realises 4241425 (dec_true fact648) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_true fact661) (dec_true fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_true fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow625 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))), inferInstance, fact672, realises625⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact673, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact673) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_true fact688) (dec_true fact689) (dec_true fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact699, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_true fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact723, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact747, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact748, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact748) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact773, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact1808, Shared03.fact1813, Shared00.fact1061, Shared00.fact1071, Shared03.fact1805, Shared00.fact1072, Shared00.fact1065, Shared00.fact1039, Shared00.fact1063, Shared00.fact1040, Shared00.fact1047, Shared03.fact1799, Shared03.fact1796, Shared00.fact1062, Shared00.fact1052, Shared00.fact1049, Shared00.fact1048, Shared00.fact1073, Shared00.fact1059, Shared03.fact1801, Shared00.fact1060, Shared00.fact1064, Shared03.fact1793⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false Shared03.fact1808) (dec_false Shared03.fact1813) (dec_false Shared00.fact1061) (dec_false Shared00.fact1071) (dec_true Shared03.fact1805) (dec_false Shared00.fact1072) (dec_false Shared00.fact1065) (dec_false Shared00.fact1039) (dec_false Shared00.fact1063) (dec_false Shared00.fact1040) (dec_false Shared00.fact1047) (dec_true Shared03.fact1799) (dec_true Shared03.fact1796) (dec_true Shared00.fact1062) (dec_true Shared00.fact1052) (dec_true Shared00.fact1049) (dec_true Shared00.fact1048) (dec_false Shared00.fact1073) (dec_false Shared00.fact1059) (dec_false Shared03.fact1801) (dec_false Shared00.fact1060) (dec_false Shared00.fact1064) (dec_true Shared03.fact1793)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact1810, realises661⟩
-- 11111110000000010100001: cohen-modified-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness670 : (TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank) ∧ (T1Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank) ∧ (T2Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(CompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(PrespectralSpace TopologyByExample.CohenModifiedPlank)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(Finite TopologyByExample.CohenModifiedPlank)) ∧ (¬(Countable TopologyByExample.CohenModifiedPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (BaireSpace TopologyByExample.CohenModifiedPlank) := ⟨fact775, fact777, fact778, fact776, fact779, fact780, fact781, fact783, fact784, fact788, fact787, fact789, fact790, fact786, fact791, fact792, fact793, fact794, fact796, fact795, fact782, fact797, fact798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises670 : Core.studyRow (TopologyByExample.CohenModifiedPlank) = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  Core.mk_realises 4358271 (dec_true fact775) (dec_true fact777) (dec_true fact778) (dec_true fact776) (dec_true fact779) (dec_true fact780) (dec_true fact781) (dec_false fact783) (dec_false fact784) (dec_false fact788) (dec_false fact787) (dec_false fact789) (dec_false fact790) (dec_false fact786) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_true fact794) (dec_false fact796) (dec_false fact795) (dec_false fact782) (dec_false fact797) (dec_true fact798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow670 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CohenModifiedPlank), inferInstance, fact799, realises670⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact810, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_true fact810) (dec_true fact812) (dec_true fact813) (dec_false fact814) (dec_true fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_true fact824)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact825, realises791⟩
-- 00001110111101100000101: sum(nat-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness792 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises792 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  Core.mk_realises 5271408 (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_true fact831) (dec_true fact832) (dec_false fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_true fact848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow792 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact849, realises792⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact850, Shared00.fact1537, Shared00.fact1520, Shared00.fact1539, Shared00.fact1513, Shared00.fact1540, Shared00.fact1533, fact851, Shared00.fact1527, fact809, fact811, Shared00.fact1509, Shared00.fact1499, Shared00.fact1522, Shared00.fact1504, Shared00.fact1497, Shared00.fact1524, Shared00.fact1547, Shared00.fact1515, Shared00.fact1511, Shared00.fact1518, Shared00.fact1529, Shared00.fact1495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact850) (dec_false Shared00.fact1537) (dec_false Shared00.fact1520) (dec_false Shared00.fact1539) (dec_false Shared00.fact1513) (dec_false Shared00.fact1540) (dec_false Shared00.fact1533) (dec_true fact851) (dec_true Shared00.fact1527) (dec_true fact809) (dec_true fact811) (dec_true Shared00.fact1509) (dec_false Shared00.fact1499) (dec_true Shared00.fact1522) (dec_true Shared00.fact1504) (dec_false Shared00.fact1497) (dec_false Shared00.fact1524) (dec_false Shared00.fact1547) (dec_false Shared00.fact1515) (dec_false Shared00.fact1511) (dec_true Shared00.fact1518) (dec_false Shared00.fact1529) (dec_true Shared00.fact1495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared00.fact1535, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨Shared03.fact1247, Shared03.fact1249, Shared03.fact1241, Shared03.fact1250, Shared03.fact1238, Shared03.fact1251, Shared03.fact1246, Shared03.fact1227, Shared03.fact1244, Shared03.fact1228, Shared03.fact1232, Shared03.fact1236, Shared03.fact1234, Shared03.fact1242, Shared03.fact1235, Shared03.fact1233, Shared03.fact1243, Shared03.fact1252, Shared03.fact1239, Shared03.fact1237, Shared03.fact1240, Shared03.fact1245, Shared03.fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true Shared03.fact1247) (dec_false Shared03.fact1249) (dec_false Shared03.fact1241) (dec_false Shared03.fact1250) (dec_true Shared03.fact1238) (dec_true Shared03.fact1251) (dec_true Shared03.fact1246) (dec_true Shared03.fact1227) (dec_true Shared03.fact1244) (dec_true Shared03.fact1228) (dec_true Shared03.fact1232) (dec_true Shared03.fact1236) (dec_false Shared03.fact1234) (dec_true Shared03.fact1242) (dec_true Shared03.fact1235) (dec_false Shared03.fact1233) (dec_false Shared03.fact1243) (dec_false Shared03.fact1252) (dec_false Shared03.fact1239) (dec_false Shared03.fact1237) (dec_true Shared03.fact1240) (dec_false Shared03.fact1245) (dec_true Shared03.fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared03.fact1248, realises794⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact852, fact853, fact854, fact855, fact856, fact858, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact878⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_true fact858) (dec_true fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_false fact875) (dec_true fact878)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact879, realises801⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact890, fact892, fact893, fact894, fact895, fact897, fact899, fact900, fact901, fact902, fact903, fact905, fact906, fact907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_true fact890) (dec_true fact892) (dec_true fact893) (dec_false fact894) (dec_true fact895) (dec_true fact897) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_true fact905) (dec_false fact906) (dec_true fact907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact908, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_true fact915) (dec_false fact916) (dec_true fact917) (dec_true fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_false fact930) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact932, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact933, Shared02.fact1507, Shared02.fact1494, Shared02.fact1509, Shared02.fact1489, Shared02.fact1510, Shared02.fact1504, fact934, Shared02.fact1499, fact889, fact891, Shared02.fact1486, Shared02.fact1482, Shared02.fact1495, fact896, fact898, Shared02.fact1497, Shared02.fact1517, Shared02.fact1490, Shared02.fact1487, fact904, Shared02.fact1500, Shared02.fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact933) (dec_false Shared02.fact1507) (dec_false Shared02.fact1494) (dec_false Shared02.fact1509) (dec_false Shared02.fact1489) (dec_false Shared02.fact1510) (dec_false Shared02.fact1504) (dec_true fact934) (dec_true Shared02.fact1499) (dec_true fact889) (dec_true fact891) (dec_true Shared02.fact1486) (dec_false Shared02.fact1482) (dec_true Shared02.fact1495) (dec_true fact896) (dec_true fact898) (dec_false Shared02.fact1497) (dec_false Shared02.fact1517) (dec_false Shared02.fact1490) (dec_false Shared02.fact1487) (dec_true fact904) (dec_false Shared02.fact1500) (dec_true Shared02.fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared02.fact1505, realises861⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared03.fact575, Shared03.fact567, Shared03.fact556, Shared03.fact555, Shared03.fact568, Shared03.fact577, Shared03.fact574, Shared03.fact549, Shared03.fact572, Shared03.fact550, Shared03.fact553, Shared03.fact565, Shared03.fact559, Shared03.fact563, Shared03.fact564, Shared03.fact557, Shared03.fact570, Shared03.fact548, Shared03.fact558, Shared03.fact566, Shared03.fact569, Shared03.fact573, Shared03.fact552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared03.fact575) (dec_true Shared03.fact567) (dec_true Shared03.fact556) (dec_true Shared03.fact555) (dec_true Shared03.fact568) (dec_true Shared03.fact577) (dec_true Shared03.fact574) (dec_true Shared03.fact549) (dec_true Shared03.fact572) (dec_true Shared03.fact550) (dec_true Shared03.fact553) (dec_true Shared03.fact565) (dec_false Shared03.fact559) (dec_true Shared03.fact563) (dec_true Shared03.fact564) (dec_true Shared03.fact557) (dec_false Shared03.fact570) (dec_true Shared03.fact548) (dec_false Shared03.fact558) (dec_false Shared03.fact566) (dec_true Shared03.fact569) (dec_false Shared03.fact573) (dec_true Shared03.fact552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared03.fact576, realises886⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact241, fact240, fact277, fact239, fact246, fact857, fact859, fact254, fact256, fact259, fact258, fact267, fact263, fact266, fact274, fact354, fact279, fact935, fact278, fact283, fact285, fact251, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact241) (dec_true fact240) (dec_true fact277) (dec_true fact239) (dec_true fact246) (dec_true fact857) (dec_true fact859) (dec_false fact254) (dec_false fact256) (dec_false fact259) (dec_false fact258) (dec_true fact267) (dec_true fact263) (dec_true fact266) (dec_true fact274) (dec_true fact354) (dec_false fact279) (dec_true fact935) (dec_false fact278) (dec_false fact283) (dec_true fact285) (dec_false fact251) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact289, realises887⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact364, fact366, fact936, fact937, fact370, fact938, fact939, fact940, fact941, fact942, fact943, fact378, fact382, fact384, fact386, fact388, fact390, fact944, fact945, fact394, fact396, fact398, fact946⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact364) (dec_true fact366) (dec_false fact936) (dec_false fact937) (dec_true fact370) (dec_true fact938) (dec_true fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_true fact378) (dec_false fact382) (dec_true fact384) (dec_true fact386) (dec_false fact388) (dec_false fact390) (dec_false fact944) (dec_false fact945) (dec_false fact394) (dec_true fact396) (dec_true fact398) (dec_true fact946)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact401, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact947, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact947) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_true fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_true fact968) (dec_true fact969) (dec_true fact970)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact971, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact403, fact405, fact972, fact973, fact409, fact974, fact975, fact976, fact977, fact978, fact979, fact417, fact419, fact421, fact423, fact425, fact427, fact980, fact981, fact431, fact433, fact435, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact403) (dec_true fact405) (dec_false fact972) (dec_false fact973) (dec_true fact409) (dec_true fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact417) (dec_false fact419) (dec_true fact421) (dec_true fact423) (dec_false fact425) (dec_false fact427) (dec_false fact980) (dec_false fact981) (dec_true fact431) (dec_true fact433) (dec_true fact435) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact438, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact983, fact984, fact985, fact986, fact987, fact989, fact990, fact993, fact995, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_true fact989) (dec_true fact990) (dec_false fact993) (dec_false fact995) (dec_false fact998) (dec_false fact999) (dec_true fact1000) (dec_false fact1001) (dec_true fact1002) (dec_true fact1003) (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_true fact1009) (dec_true fact1010) (dec_true fact1012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1013, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1014, fact1024, fact1032, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1033, fact1047, fact1025, fact1048, fact1049, fact1031, fact1051, fact1034, fact1052, fact1053, fact1054⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1014) (dec_false fact1024) (dec_false fact1032) (dec_false fact1038) (dec_true fact1039) (dec_true fact1040) (dec_true fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_true fact1033) (dec_true fact1047) (dec_true fact1025) (dec_true fact1048) (dec_false fact1049) (dec_false fact1031) (dec_false fact1051) (dec_true fact1034) (dec_true fact1052) (dec_true fact1053) (dec_true fact1054)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1055, realises1090⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1056, fact1057, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1056) (dec_true fact1057) (dec_true fact1059) (dec_true fact1060) (dec_true fact1061) (dec_true fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1070) (dec_true fact1071) (dec_true fact1072) (dec_false fact1073) (dec_true fact1074) (dec_false fact1075) (dec_true fact1076) (dec_true fact1077) (dec_true fact1078) (dec_true fact1079)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1080, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared00.fact531, Shared00.fact523, Shared02.fact1801, Shared02.fact1800, Shared00.fact524, Shared00.fact533, Shared00.fact530, Shared00.fact505, Shared00.fact529, Shared00.fact506, Shared00.fact509, Shared02.fact1805, Shared00.fact515, Shared02.fact1804, Shared00.fact518, Shared00.fact513, Shared00.fact527, Shared00.fact504, Shared00.fact514, Shared02.fact1809, Shared00.fact526, Shared00.fact525, Shared00.fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared00.fact531) (dec_true Shared00.fact523) (dec_true Shared02.fact1801) (dec_true Shared02.fact1800) (dec_true Shared00.fact524) (dec_true Shared00.fact533) (dec_true Shared00.fact530) (dec_true Shared00.fact505) (dec_true Shared00.fact529) (dec_true Shared00.fact506) (dec_true Shared00.fact509) (dec_true Shared02.fact1805) (dec_false Shared00.fact515) (dec_true Shared02.fact1804) (dec_true Shared00.fact518) (dec_true Shared00.fact513) (dec_false Shared00.fact527) (dec_true Shared00.fact504) (dec_false Shared00.fact514) (dec_true Shared02.fact1809) (dec_true Shared00.fact526) (dec_true Shared00.fact525) (dec_true Shared00.fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared02.fact1816, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact153, fact152, fact1058, fact1026, fact158, fact988, fact170, fact992, fact994, fact997, fact996, fact166, fact168, fact171, fact175, fact177, fact179, fact174, fact1050, fact183, fact486, fact489, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact153) (dec_true fact152) (dec_true fact1058) (dec_true fact1026) (dec_true fact158) (dec_true fact988) (dec_true fact170) (dec_false fact992) (dec_false fact994) (dec_false fact997) (dec_false fact996) (dec_true fact166) (dec_true fact168) (dec_true fact171) (dec_true fact175) (dec_true fact177) (dec_false fact179) (dec_true fact174) (dec_false fact1050) (dec_true fact183) (dec_true fact486) (dec_true fact489) (dec_true fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact188, realises1114⟩
-- 00001110100000010000100: sum(discrete-ordinal-limit-successors, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1140 : (¬(TopologyByExample.TDSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1081, fact1082, fact1083, fact1084, fact1090, fact1093, fact1095, fact1096, fact1103, fact1104, fact1105, fact1106, fact1109, fact1110, fact1111, fact1113, fact1115, fact1116, fact1117, fact1119, fact1121, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1140 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  Core.mk_realises 1081712 (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1090) (dec_true fact1093) (dec_true fact1095) (dec_false fact1096) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1113) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1119) (dec_true fact1121) (dec_false fact1124) (dec_false fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1127, realises1140⟩
-- 11001000000100000001000: countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1189 : (TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point) ∧ (T1Space TopologyByExample.CountableCoreExample.Point) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(T2Space TopologyByExample.CountableCoreExample.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.CountableCoreExample.Point) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CountableCoreExample.Point)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point) ∧ (¬(CompactSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(Finite TopologyByExample.CountableCoreExample.Point)) ∧ (Countable TopologyByExample.CountableCoreExample.Point) ∧ (¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point)) ∧ (¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point)) ∧ (¬(BaireSpace TopologyByExample.CountableCoreExample.Point)) := ⟨fact1128, Shared03.fact517, Shared03.fact539, Shared03.fact543, fact1129, Shared03.fact544, Shared03.fact541, fact1130, fact1131, fact1133, fact1132, Shared03.fact536, Shared03.fact526, Shared03.fact527, Shared03.fact528, Shared03.fact524, Shared03.fact540, Shared03.fact534, Shared03.fact538, Shared03.fact518, Shared03.fact532, Shared03.fact533, Shared03.fact523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1189 : Core.studyRow (TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (526355 : Nat).testBit i.val) :=
  Core.mk_realises 526355 (dec_true fact1128) (dec_true Shared03.fact517) (dec_false Shared03.fact539) (dec_false Shared03.fact543) (dec_true fact1129) (dec_false Shared03.fact544) (dec_false Shared03.fact541) (dec_false fact1130) (dec_false fact1131) (dec_false fact1133) (dec_false fact1132) (dec_true Shared03.fact536) (dec_false Shared03.fact526) (dec_false Shared03.fact527) (dec_false Shared03.fact528) (dec_false Shared03.fact524) (dec_false Shared03.fact540) (dec_false Shared03.fact534) (dec_false Shared03.fact538) (dec_true Shared03.fact518) (dec_false Shared03.fact532) (dec_false Shared03.fact533) (dec_false Shared03.fact523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526355 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableCoreExample.Point), inferInstance, Shared03.fact542, realises1189⟩
-- 00000000000100000001000: sum(sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros), countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1192 : (¬(TopologyByExample.TDSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) := ⟨fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1192 : Core.studyRow (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (526336 : Nat).testBit i.val) :=
  Core.mk_realises 526336 (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526336 : Nat).testBit i.val) :=
  ⟨(((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1157, realises1192⟩
-- 00001000000100000001000: sum(countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1195 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (526352 : Nat).testBit i.val) :=
  Core.mk_realises 526352 (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1181, realises1195⟩
-- 10000000000100000001000: sum(countable-branch-space, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1198 : (TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1198 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (526337 : Nat).testBit i.val) :=
  Core.mk_realises 526337 (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1205, realises1198⟩
-- 10001000000100000001000: sum(countable-branch-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1201 : (TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) := ⟨fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1201 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (526353 : Nat).testBit i.val) :=
  Core.mk_realises 526353 (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact1229, realises1201⟩
-- 11001000000101100001001: sum(alexandroff-duplicate(almost-disjoint-noetherian-nat), column-limit-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1229 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) := ⟨fact1232, fact1233, fact1234, fact1235, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1247, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1257, fact1258, fact1259, fact1262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1229 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)) = (fun i ↦ (4745235 : Nat).testBit i.val) :=
  Core.mk_realises 4745235 (dec_true fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1247) (dec_false fact1249) (dec_true fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)), inferInstance, fact1264, realises1229⟩
-- 11001000000111100000101: alexandroff-duplicate(countable-power-cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1235 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Countable (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) := ⟨Shared03.fact87, Shared03.fact51, Shared03.fact83, Shared03.fact94, Shared03.fact57, Shared03.fact96, Shared03.fact59, Shared03.fact56, Shared03.fact88, Shared03.fact61, Shared03.fact60, Shared03.fact70, Shared03.fact66, Shared03.fact85, fact1266, Shared03.fact64, Shared03.fact86, Shared03.fact97, Shared03.fact79, Shared03.fact75, Shared03.fact81, Shared03.fact90, Shared03.fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1235 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) = (fun i ↦ (5273619 : Nat).testBit i.val) :=
  Core.mk_realises 5273619 (dec_true Shared03.fact87) (dec_true Shared03.fact51) (dec_false Shared03.fact83) (dec_false Shared03.fact94) (dec_true Shared03.fact57) (dec_false Shared03.fact96) (dec_false Shared03.fact59) (dec_false Shared03.fact56) (dec_false Shared03.fact88) (dec_false Shared03.fact61) (dec_false Shared03.fact60) (dec_true Shared03.fact70) (dec_true Shared03.fact66) (dec_true Shared03.fact85) (dec_true fact1266) (dec_false Shared03.fact64) (dec_false Shared03.fact86) (dec_false Shared03.fact97) (dec_false Shared03.fact79) (dec_false Shared03.fact75) (dec_true Shared03.fact81) (dec_false Shared03.fact90) (dec_true Shared03.fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273619 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)), inferInstance, Shared03.fact92, realises1235⟩
-- 11001000000101100000101: sum(alexandroff-duplicate(countable-power-cofinite-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1240 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) := ⟨fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1240 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)) = (fun i ↦ (5269523 : Nat).testBit i.val) :=
  Core.mk_realises 5269523 (dec_true fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_false fact1288) (dec_true fact1289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269523 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)), inferInstance, fact1290, realises1240⟩
-- 11001000000101100001111: sum(alexandroff-duplicate(cofinite-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1246 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) := ⟨fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1246 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)) = (fun i ↦ (7890963 : Nat).testBit i.val) :=
  Core.mk_realises 7890963 (dec_true fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_true fact1311) (dec_true fact1312) (dec_true fact1313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890963 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)), inferInstance, fact1314, realises1246⟩
-- 11001000000010000000101: sum(alexandroff-duplicate(countable-power-cofinite-naturals), cofinite-point(metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1247 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) := ⟨fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1247 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) = (fun i ↦ (5246995 : Nat).testBit i.val) :=
  Core.mk_realises 5246995 (dec_true fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_true fact1335) (dec_false fact1336) (dec_true fact1337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1247 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))), inferInstance, fact1338, realises1247⟩
-- 10001000000110000001111: open-extension(duplicate-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1267 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) := ⟨Shared03.fact825, Shared03.fact828, Shared03.fact816, Shared03.fact829, Shared03.fact812, Shared03.fact832, Shared03.fact823, fact1340, fact1342, fact1345, fact1347, Shared03.fact809, Shared03.fact807, Shared03.fact818, fact1348, Shared03.fact806, fact1351, fact1353, fact1355, fact1356, Shared03.fact814, Shared03.fact821, Shared03.fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1267 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7870481 : Nat).testBit i.val) :=
  Core.mk_realises 7870481 (dec_true Shared03.fact825) (dec_false Shared03.fact828) (dec_false Shared03.fact816) (dec_false Shared03.fact829) (dec_true Shared03.fact812) (dec_false Shared03.fact832) (dec_false Shared03.fact823) (dec_false fact1340) (dec_false fact1342) (dec_false fact1345) (dec_false fact1347) (dec_true Shared03.fact809) (dec_true Shared03.fact807) (dec_false Shared03.fact818) (dec_false fact1348) (dec_false Shared03.fact806) (dec_false fact1351) (dec_false fact1353) (dec_false fact1355) (dec_true fact1356) (dec_true Shared03.fact814) (dec_true Shared03.fact821) (dec_true Shared03.fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7870481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)), inferInstance, Shared03.fact827, realises1267⟩
-- 10001000000110000000101: open-extension(sum(duplicate-coded-cylinder-space, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1269 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) := ⟨fact1358, fact1360, fact1361, fact1362, fact1364, fact1366, fact1368, fact1370, fact1372, fact1374, fact1376, fact1378, fact1379, fact1381, fact1383, fact1385, fact1387, fact1388, fact1390, fact1392, fact1394, fact1396, fact1398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1269 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) = (fun i ↦ (5249041 : Nat).testBit i.val) :=
  Core.mk_realises 5249041 (dec_true fact1358) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1364) (dec_false fact1366) (dec_false fact1368) (dec_false fact1370) (dec_false fact1372) (dec_false fact1374) (dec_false fact1376) (dec_true fact1378) (dec_true fact1379) (dec_false fact1381) (dec_false fact1383) (dec_false fact1385) (dec_false fact1387) (dec_false fact1388) (dec_false fact1390) (dec_false fact1392) (dec_true fact1394) (dec_false fact1396) (dec_true fact1398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))), inferInstance, fact1400, realises1269⟩
-- 11001000000100000001111: duplicate-coded-cylinder-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1270 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) := ⟨Shared03.fact824, Shared03.fact810, fact1401, fact1402, Shared03.fact811, Shared03.fact831, Shared03.fact822, fact1339, fact1341, fact1344, fact1346, Shared03.fact808, fact1349, Shared03.fact817, fact1343, Shared03.fact805, fact1350, fact1406, fact1354, Shared03.fact819, Shared03.fact813, Shared03.fact820, Shared03.fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1270 : Core.studyRow (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) = (fun i ↦ (7866387 : Nat).testBit i.val) :=
  Core.mk_realises 7866387 (dec_true Shared03.fact824) (dec_true Shared03.fact810) (dec_false fact1401) (dec_false fact1402) (dec_true Shared03.fact811) (dec_false Shared03.fact831) (dec_false Shared03.fact822) (dec_false fact1339) (dec_false fact1341) (dec_false fact1344) (dec_false fact1346) (dec_true Shared03.fact808) (dec_false fact1349) (dec_false Shared03.fact817) (dec_false fact1343) (dec_false Shared03.fact805) (dec_false fact1350) (dec_false fact1406) (dec_false fact1354) (dec_true Shared03.fact819) (dec_true Shared03.fact813) (dec_true Shared03.fact820) (dec_true Shared03.fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point), inferInstance, Shared03.fact826, realises1270⟩
-- 11001000000100000000101: sum(duplicate-coded-cylinder-space, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1272 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1357, fact1407, fact1408, fact1409, fact1363, fact1365, fact1367, fact1369, fact1371, fact1373, fact1375, fact1377, fact1410, fact1380, fact1382, fact1384, fact1386, fact1411, fact1389, fact1391, fact1393, fact1395, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1272 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5244947 : Nat).testBit i.val) :=
  Core.mk_realises 5244947 (dec_true fact1357) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1363) (dec_false fact1365) (dec_false fact1367) (dec_false fact1369) (dec_false fact1371) (dec_false fact1373) (dec_false fact1375) (dec_true fact1377) (dec_false fact1410) (dec_false fact1380) (dec_false fact1382) (dec_false fact1384) (dec_false fact1386) (dec_false fact1411) (dec_false fact1389) (dec_false fact1391) (dec_true fact1393) (dec_false fact1395) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1399, realises1272⟩
-- 00000000000100000001111: sum(sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line), duplicate-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1274 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1274 : Core.studyRow ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7866368 : Nat).testBit i.val) :=
  Core.mk_realises 7866368 (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866368 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1435, realises1274⟩
-- 00001000000100000000111: sum(closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott))), duplicate-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1280 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) := ⟨fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1280 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7342096 : Nat).testBit i.val) :=
  Core.mk_realises 7342096 (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1280 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1459, realises1280⟩
-- 00001000000110000000101: sum(open-extension(sum(duplicate-coded-cylinder-space, discrete-reals)), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1284 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5249040 : Nat).testBit i.val) :=
  Core.mk_realises 5249040 (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1471) (dec_true fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_false fact1481) (dec_true fact1482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1483, realises1284⟩
-- 00001000000110000001111: sum(open-extension(duplicate-coded-cylinder-space), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1288 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1288 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7870480 : Nat).testBit i.val) :=
  Core.mk_realises 7870480 (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_true fact1504) (dec_true fact1505) (dec_true fact1506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1288 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7870480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1507, realises1288⟩
-- 10000000000100000000111: sum(closed-extension(product(line-two-origins, nat-upper-alexandrov)), duplicate-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1292 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) := ⟨fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1292 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7342081 : Nat).testBit i.val) :=
  Core.mk_realises 7342081 (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_true fact1529) (dec_true fact1530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1531, realises1292⟩
-- 10000000000110000001111: sum(open-extension(duplicate-coded-cylinder-space), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1300 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1300 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7870465 : Nat).testBit i.val) :=
  Core.mk_realises 7870465 (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553) (dec_true fact1554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7870465 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1555, realises1300⟩
-- 11001000000100000000111: sum(duplicate-coded-cylinder-space, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1309 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) := ⟨fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1309 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)) = (fun i ↦ (7342099 : Nat).testBit i.val) :=
  Core.mk_realises 7342099 (dec_true fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342099 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)), inferInstance, fact1579, realises1309⟩
-- 11001000000010010001110: convergent-rows
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1319 : (TopologyByExample.TDSpace TopologyByExample.ConvergentRows.Point) ∧ (T1Space TopologyByExample.ConvergentRows.Point) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(T2Space TopologyByExample.ConvergentRows.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.ConvergentRows.Point) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(AlexandrovDiscrete TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ConvergentRows.Point)) ∧ (CompactSpace TopologyByExample.ConvergentRows.Point) ∧ (¬(LocallyCompactSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(PrespectralSpace TopologyByExample.ConvergentRows.Point)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ConvergentRows.Point) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(Finite TopologyByExample.ConvergentRows.Point)) ∧ (Countable TopologyByExample.ConvergentRows.Point) ∧ (FirstCountableTopology TopologyByExample.ConvergentRows.Point) ∧ (SecondCountableTopology TopologyByExample.ConvergentRows.Point) ∧ (¬(BaireSpace TopologyByExample.ConvergentRows.Point)) := ⟨fact1581, fact1580, fact1590, fact1588, fact1591, fact1598, fact1597, fact1599, fact1601, fact1603, fact1602, fact1605, fact1584, fact1586, fact1606, fact1604, fact1607, fact1609, fact1610, fact1600, fact1583, fact1582, fact1611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1319 : Core.studyRow (TopologyByExample.ConvergentRows.Point) = (fun i ↦ (3706899 : Nat).testBit i.val) :=
  Core.mk_realises 3706899 (dec_true fact1581) (dec_true fact1580) (dec_false fact1590) (dec_false fact1588) (dec_true fact1591) (dec_false fact1598) (dec_false fact1597) (dec_false fact1599) (dec_false fact1601) (dec_false fact1603) (dec_false fact1602) (dec_false fact1605) (dec_true fact1584) (dec_false fact1586) (dec_false fact1606) (dec_true fact1604) (dec_false fact1607) (dec_false fact1609) (dec_false fact1610) (dec_true fact1600) (dec_true fact1583) (dec_true fact1582) (dec_false fact1611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1319 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706899 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConvergentRows.Point), inferInstance, fact1592, realises1319⟩
-- 00001100100010010001001: countable-scott-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1320 : (¬(TopologyByExample.TDSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(T1Space TopologyByExample.CountableScottLattice.Space)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(T2Space TopologyByExample.CountableScottLattice.Space)) ∧ (TopologyByExample.DSpace TopologyByExample.CountableScottLattice.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CountableScottLattice.Space) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CountableScottLattice.Space)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.CountableScottLattice.Space) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CountableScottLattice.Space)) ∧ (CompactSpace TopologyByExample.CountableScottLattice.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(PrespectralSpace TopologyByExample.CountableScottLattice.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CountableScottLattice.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(Finite TopologyByExample.CountableScottLattice.Space)) ∧ (Countable TopologyByExample.CountableScottLattice.Space) ∧ (¬(FirstCountableTopology TopologyByExample.CountableScottLattice.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.CountableScottLattice.Space)) ∧ (BaireSpace TopologyByExample.CountableScottLattice.Space) := ⟨Shared02.fact681, Shared02.fact675, Shared02.fact677, Shared02.fact682, Shared02.fact670, Shared02.fact656, Shared02.fact657, Shared02.fact659, Shared02.fact679, Shared02.fact662, Shared02.fact661, Shared02.fact667, Shared02.fact665, Shared02.fact660, Shared02.fact666, Shared02.fact664, Shared02.fact678, Shared02.fact684, Shared02.fact671, Shared02.fact668, Shared02.fact658, Shared02.fact680, Shared02.fact663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1320 : Core.studyRow (TopologyByExample.CountableScottLattice.Space) = (fun i ↦ (4755760 : Nat).testBit i.val) :=
  Core.mk_realises 4755760 (dec_false Shared02.fact681) (dec_false Shared02.fact675) (dec_false Shared02.fact677) (dec_false Shared02.fact682) (dec_true Shared02.fact670) (dec_true Shared02.fact656) (dec_false Shared02.fact657) (dec_false Shared02.fact659) (dec_true Shared02.fact679) (dec_false Shared02.fact662) (dec_false Shared02.fact661) (dec_false Shared02.fact667) (dec_true Shared02.fact665) (dec_false Shared02.fact660) (dec_false Shared02.fact666) (dec_true Shared02.fact664) (dec_false Shared02.fact678) (dec_false Shared02.fact684) (dec_false Shared02.fact671) (dec_true Shared02.fact668) (dec_false Shared02.fact658) (dec_false Shared02.fact680) (dec_true Shared02.fact663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableScottLattice.Space), inferInstance, Shared02.fact655, realises1320⟩
-- 11001000000101000001111: duplicate-cofinite-left-ray-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1321 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) := ⟨Shared02.fact1549, Shared02.fact1538, Shared01.fact538, Shared01.fact545, Shared02.fact1539, Shared01.fact546, Shared01.fact529, Shared01.fact524, Shared01.fact542, Shared01.fact526, Shared01.fact530, Shared02.fact1532, Shared02.fact1525, Shared02.fact1543, Shared02.fact1528, Shared01.fact531, Shared01.fact540, Shared01.fact547, Shared01.fact536, Shared02.fact1535, Shared01.fact537, Shared01.fact543, Shared02.fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1321 : Core.studyRow (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) = (fun i ↦ (7874579 : Nat).testBit i.val) :=
  Core.mk_realises 7874579 (dec_true Shared02.fact1549) (dec_true Shared02.fact1538) (dec_false Shared01.fact538) (dec_false Shared01.fact545) (dec_true Shared02.fact1539) (dec_false Shared01.fact546) (dec_false Shared01.fact529) (dec_false Shared01.fact524) (dec_false Shared01.fact542) (dec_false Shared01.fact526) (dec_false Shared01.fact530) (dec_true Shared02.fact1532) (dec_false Shared02.fact1525) (dec_true Shared02.fact1543) (dec_false Shared02.fact1528) (dec_false Shared01.fact531) (dec_false Shared01.fact540) (dec_false Shared01.fact547) (dec_false Shared01.fact536) (dec_true Shared02.fact1535) (dec_true Shared01.fact537) (dec_true Shared01.fact543) (dec_true Shared02.fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874579 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat), inferInstance, Shared02.fact1552, realises1321⟩
-- 11001000000101000001001: sum(duplicate-cofinite-left-ray-rationals, alexandroff-duplicate(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1340 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared02.fact1550, fact1612, fact1613, fact1614, Shared02.fact1540, Shared02.fact1554, Shared02.fact1548, Shared02.fact1518, Shared02.fact1546, Shared02.fact1519, Shared02.fact1522, Shared02.fact1533, Shared02.fact1526, Shared02.fact1544, Shared02.fact1529, Shared02.fact1523, Shared02.fact1545, fact1615, Shared02.fact1541, Shared02.fact1536, Shared02.fact1542, Shared02.fact1547, Shared02.fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1340 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4728851 : Nat).testBit i.val) :=
  Core.mk_realises 4728851 (dec_true Shared02.fact1550) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_true Shared02.fact1540) (dec_false Shared02.fact1554) (dec_false Shared02.fact1548) (dec_false Shared02.fact1518) (dec_false Shared02.fact1546) (dec_false Shared02.fact1519) (dec_false Shared02.fact1522) (dec_true Shared02.fact1533) (dec_false Shared02.fact1526) (dec_true Shared02.fact1544) (dec_false Shared02.fact1529) (dec_false Shared02.fact1523) (dec_false Shared02.fact1545) (dec_false fact1615) (dec_false Shared02.fact1541) (dec_true Shared02.fact1536) (dec_false Shared02.fact1542) (dec_false Shared02.fact1547) (dec_true Shared02.fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728851 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared02.fact1553, realises1340⟩
-- 11001110000010000000100: sum(cofinite-point(rationals), double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1363 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (T1Space ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1363 : Core.studyRow ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1052787 : Nat).testBit i.val) :=
  Core.mk_realises 1052787 (dec_true fact1616) (dec_true fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_false fact1637) (dec_false fact1638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1363 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052787 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, fact1639, realises1363⟩
-- 11001110000010000000101: sum(cofinite-point(alexandroff-duplicate(rationals)), double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1366 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) := ⟨fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1366 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (5247091 : Nat).testBit i.val) :=
  Core.mk_realises 5247091 (dec_true fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_false fact1661) (dec_true fact1662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1366 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, fact1663, realises1366⟩
-- 11001000000010010000100: sum(convergent-rows, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1367 : (TopologyByExample.TDSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (T1Space ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(T2Space ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (CompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Finite ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FirstCountableTopology ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(BaireSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1367 : Core.studyRow ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1085459 : Nat).testBit i.val) :=
  Core.mk_realises 1085459 (dec_true fact1664) (dec_true fact1665) (dec_false fact1666) (dec_false fact1667) (dec_true fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_false fact1677) (dec_false fact1678) (dec_true fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1367 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085459 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, fact1687, realises1367⟩
-- 11001000000010010000110: sum(convergent-rows, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1368 : (TopologyByExample.TDSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (T1Space ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(T2Space ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (CompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(Finite ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (FirstCountableTopology ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (SecondCountableTopology ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(BaireSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) := ⟨fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1368 : Core.studyRow ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)) = (fun i ↦ (3182611 : Nat).testBit i.val) :=
  Core.mk_realises 3182611 (dec_true fact1688) (dec_true fact1689) (dec_false fact1690) (dec_false fact1691) (dec_true fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_false fact1702) (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_true fact1710) (dec_false fact1711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182611 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)), inferInstance, fact1712, realises1368⟩
-- 00001100100000010000000: sum(sum(omega-one-succ-scott, smyth-powerdomain-rationals), countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1400 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) := ⟨fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1400 : Core.studyRow (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (33072 : Nat).testBit i.val) :=
  Core.mk_realises 33072 (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_true fact1718) (dec_false fact1719) (dec_false fact1720) (dec_true fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_true fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1400 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33072 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1736, realises1400⟩
-- 00001100100000010000001: sum(sum(closed-extension(smyth-powerdomain-rationals), omega-one-succ-scott), countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1401 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) := ⟨fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1401 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (4227376 : Nat).testBit i.val) :=
  Core.mk_realises 4227376 (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_true fact1741) (dec_true fact1742) (dec_false fact1743) (dec_false fact1744) (dec_true fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_true fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_true fact1759)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1401 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227376 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1760, realises1401⟩
-- 00001100100010010000000: sum(sum(open-extension(smyth-powerdomain-rationals), omega-one-succ-scott), countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1404 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) := ⟨fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1404 : Core.studyRow (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (37168 : Nat).testBit i.val) :=
  Core.mk_realises 37168 (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_true fact1765) (dec_true fact1766) (dec_false fact1767) (dec_false fact1768) (dec_true fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_true fact1773) (dec_false fact1774) (dec_false fact1775) (dec_true fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1404 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37168 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1784, realises1404⟩
-- 00001100100010010000001: sum(countable-scott-lattice, either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1405 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (CompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (BaireSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := ⟨fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1405 : Core.studyRow ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (4231472 : Nat).testBit i.val) :=
  Core.mk_realises 4231472 (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789) (dec_true fact1790) (dec_false fact1791) (dec_false fact1792) (dec_true fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_true fact1797) (dec_false fact1798) (dec_false fact1799) (dec_true fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_true fact1807)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1405 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1808, realises1405⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
