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
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.TailCleanupMainClosures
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
  propLogic51 _ _ _ Shared00.fact1107 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact1 : ¬(T2Space (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1120 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact2 : LocallyCompactSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact126 Shared00.fact1108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact3 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1124 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact4 : ¬(BaireSpace (sp36)) :=
  propLogic51 _ _ _ Shared00.fact1085 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp66)))
private theorem fact5 : TopologyByExample.TDSpace (sp52) :=
  propLogic52 _ _ _ Shared03.fact888 Shared03.fact389 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact6 : ¬(T1Space (sp52)) :=
  propLogic51 _ _ _ Shared02.fact1902 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact1107 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact8 : ¬(T2Space (sp52)) :=
  propLogic51 _ _ _ Shared00.fact1120 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact363 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact398 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic51 _ _ _ Shared03.fact386 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact12 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact16 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic52 _ _ _ Shared03.fact869 Shared03.fact355 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact17 : ¬(CompactSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact18 : LocallyCompactSpace (sp52) :=
  propLogic52 _ _ _ Shared03.fact880 Shared00.fact1108 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact19 : ¬(PrespectralSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact20 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic52 _ _ _ Shared03.fact865 Shared00.fact1089 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact21 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact23 : ¬(Finite (sp52)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact24 : ¬(Countable (sp52)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact25 : ¬(FirstCountableTopology (sp52)) :=
  propLogic51 _ _ _ Shared03.fact371 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact26 : ¬(SecondCountableTopology (sp52)) :=
  propLogic51 _ _ _ Shared03.fact383 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact27 : ¬(BaireSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact1085 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact28 : T0Space (sp52) :=
  propLogic52 _ _ _ Shared03.fact890 Shared03.fact393 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact29 : TopologyByExample.TDSpace (sp17) :=
  propLogic52 _ _ _ Shared03.fact1448 Shared03.fact389 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact30 : ¬(T1Space (sp17)) :=
  propLogic49 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact31 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic49 _ _ _ Shared00.fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact32 : ¬(T2Space (sp17)) :=
  propLogic49 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact33 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact363 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact34 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact398 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact35 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact386 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact36 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic51 _ _ _ Shared03.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact37 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact380 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact38 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact336 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact39 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact340 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact40 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic52 _ _ _ Shared03.fact1104 Shared03.fact355 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact41 : CompactSpace (sp17) :=
  propLogic52 _ _ _ Shared03.fact1090 Shared03.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact42 : LocallyCompactSpace (sp17) :=
  propLogic52 _ _ _ Shared00.fact706 Shared00.fact1108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact43 : PrespectralSpace (sp17) :=
  propLogic52 _ _ _ Shared00.fact685 Shared00.fact1093 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact44 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic52 _ _ _ Shared03.fact1453 Shared00.fact1089 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact45 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic49 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic49 _ _ _ Shared00.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact47 : ¬(Finite (sp17)) :=
  propLogic49 _ _ _ Shared00.fact695 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact48 : ¬(Countable (sp17)) :=
  propLogic49 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact49 : ¬(FirstCountableTopology (sp17)) :=
  propLogic51 _ _ _ Shared03.fact371 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact50 : ¬(SecondCountableTopology (sp17)) :=
  propLogic49 _ _ _ Shared03.fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact51 : ¬(BaireSpace (sp17)) :=
  propLogic51 _ _ _ Shared00.fact1085 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact52 : T0Space (sp17) :=
  propLogic52 _ _ _ Shared03.fact1115 Shared03.fact393 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp66)))
private theorem fact53 : TopologyByExample.TDSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact1044 Shared03.fact378 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact54 : TopologyByExample.TDSpace (sp43) :=
  propLogic16 _ _ fact53 («conditional_rule.open-extension-t-d» (X := (sp73)))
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
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h124 : Nonempty (sp73) := condition57
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact60 : ¬(T2Space (sp43)) :=
  have _h127 : Nonempty (sp73) := condition57
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact61 : TopologyByExample.DSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact206 Shared03.fact331 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact62 : TopologyByExample.DSpace (sp43) :=
  propLogic16 _ _ fact61 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  have _h135 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h136 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic54 _ _ _ _ _ Shared03.fact230 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact64 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic18 _ _ fact63 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact65 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  have _h141 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h142 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact66 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic18 _ _ fact65 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact67 : ¬(AlexandrovDiscrete (sp73)) :=
  have _h147 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h148 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic50 _ _ _ Shared03.fact1012 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact68 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic18 _ _ fact67 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact69 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  have _h153 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h154 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic54 _ _ _ _ _ Shared03.fact1040 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic18 _ _ fact69 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp73)) :=
  have _h159 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h160 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic50 _ _ _ Shared03.fact1016 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact72 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic18 _ _ fact71 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact73 : ¬(TopologyByExample.CSpace (sp73)) :=
  have _h165 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h166 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic50 _ _ _ Shared03.fact1015 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact74 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic18 _ _ fact73 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact75 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact194 Shared03.fact354 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact76 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic16 _ _ fact75 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact77 : CompactSpace (sp43) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact78 : LocallyCompactSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact193 Shared03.fact353 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact79 : LocallyCompactSpace (sp43) :=
  propLogic16 _ _ fact78 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact80 : PrespectralSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact192 Shared03.fact352 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact81 : PrespectralSpace (sp43) :=
  propLogic16 _ _ fact80 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact82 : TopologicalSpace.NoetherianSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact191 Shared03.fact351 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact83 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic9 _ _ fact82 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp73)))
private theorem fact84 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic16 _ _ fact83 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact85 : TopologicalSpace.NoetherianSpace (sp43) :=
  propLogic16 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact86 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h192 : Nonempty (sp73) := condition57
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact87 : ¬(Finite (sp73)) :=
  have _h196 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h197 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic50 _ _ _ Shared03.fact1032 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact88 : ¬(Finite (sp43)) :=
  propLogic18 _ _ fact87 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact89 : ¬(Countable (sp73)) :=
  have _h202 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h203 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic53 _ _ _ Shared03.fact359 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact90 : ¬(Countable (sp43)) :=
  propLogic18 _ _ fact89 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact91 : ¬(FirstCountableTopology (sp73)) :=
  have _h208 : Nonempty (CofiniteTopology ℕ) := condition55
  propLogic12 _ _ Shared03.fact324 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact92 : ¬(FirstCountableTopology (sp43)) :=
  propLogic18 _ _ fact91 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact93 : ¬(SecondCountableTopology (sp73)) :=
  have _h213 : Nonempty (CofiniteTopology ℕ) := condition55
  propLogic12 _ _ Shared03.fact366 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact94 : ¬(SecondCountableTopology (sp43)) :=
  propLogic18 _ _ fact93 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact95 : ¬(BaireSpace (sp73)) :=
  have _h218 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h219 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic84 _ _ _ _ _ _ _ Shared03.fact1021 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact96 : ¬(BaireSpace (sp43)) :=
  propLogic18 _ _ fact95 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact97 : T0Space (sp73) :=
  propLogic33 _ _ _ Shared03.fact241 Shared03.fact392 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact98 : T0Space (sp43) :=
  propLogic16 _ _ fact97 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact99 : T1Space (sp73) :=
  propLogic33 _ _ _ Shared03.fact205 Shared03.fact330 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact100 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h229 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h230 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic89 _ _ _ Shared03.fact1036 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact101 : ¬(T2Space (sp73)) :=
  have _h233 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h234 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic50 _ _ _ Shared03.fact1048 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact102 : CompactSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact1025 Shared03.fact345 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h239 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h240 : Nonempty (CofiniteTopology ℝ) := condition56
  propLogic50 _ _ _ Shared03.fact1052 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact104 : TopologyByExample.TDSpace (sp33) :=
  propLogic52 _ _ _ Shared02.fact540 Shared00.fact1400 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact105 : T1Space (sp33) :=
  propLogic52 _ _ _ Shared02.fact531 Shared00.fact1403 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1392 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact107 : ¬(T2Space (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1404 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact108 : TopologyByExample.DSpace (sp33) :=
  propLogic52 _ _ _ Shared02.fact532 Shared00.fact1389 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact109 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1405 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact110 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1398 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact111 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1370 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1396 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1371 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1373 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact115 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic52 _ _ _ Shared03.fact646 Shared00.fact1382 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact116 : ¬(CompactSpace (sp33)) :=
  propLogic49 _ _ _ Shared02.fact523 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact117 : LocallyCompactSpace (sp33) :=
  propLogic52 _ _ _ Shared03.fact645 Shared00.fact1393 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact118 : PrespectralSpace (sp33) :=
  propLogic52 _ _ _ Shared02.fact526 Shared00.fact1379 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact119 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1375 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic49 _ _ _ Shared02.fact535 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1406 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact122 : ¬(Finite (sp33)) :=
  propLogic49 _ _ _ Shared02.fact522 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact123 : Countable (sp33) :=
  propLogic52 _ _ _ Shared03.fact648 Shared00.fact1386 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact124 : ¬(FirstCountableTopology (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1391 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact125 : ¬(SecondCountableTopology (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1397 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact126 : ¬(BaireSpace (sp33)) :=
  propLogic51 _ _ _ Shared00.fact1372 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact127 : T0Space (sp33) :=
  propLogic52 _ _ _ Shared03.fact651 Shared00.fact1402 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact128 : TopologyByExample.TDSpace (sp69) :=
  propLogic55 _ _ _ Shared02.fact540 Shared03.fact166 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : T1Space (sp69) :=
  propLogic55 _ _ _ Shared02.fact531 Shared03.fact141 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic44 _ _ _ Shared02.fact1552 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(T2Space (sp69)) :=
  propLogic44 _ _ _ Shared01.fact917 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : TopologyByExample.DSpace (sp69) :=
  propLogic55 _ _ _ Shared02.fact532 Shared03.fact142 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic44 _ _ _ Shared03.fact161 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic44 _ _ _ Shared03.fact162 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic44 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic44 _ _ _ Shared03.fact155 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic44 _ _ _ Shared03.fact109 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic44 _ _ _ Shared03.fact108 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic55 _ _ _ Shared03.fact646 Shared03.fact130 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(CompactSpace (sp69)) :=
  propLogic41 _ _ _ Shared02.fact523 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : LocallyCompactSpace (sp69) :=
  propLogic55 _ _ _ Shared03.fact645 Shared03.fact129 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : PrespectralSpace (sp69) :=
  propLogic55 _ _ _ Shared02.fact526 Shared03.fact128 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic55 _ _ _ Shared02.fact521 Shared03.fact705 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic41 _ _ _ Shared02.fact535 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic44 _ _ _ Shared01.fact923 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(Finite (sp69)) :=
  propLogic44 _ _ _ Shared03.fact145 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : Countable (sp69) :=
  propLogic55 _ _ _ Shared03.fact648 Shared03.fact278 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(FirstCountableTopology (sp69)) :=
  propLogic44 _ _ _ Shared03.fact102 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(SecondCountableTopology (sp69)) :=
  propLogic44 _ _ _ Shared03.fact158 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(BaireSpace (sp69)) :=
  propLogic44 _ _ _ Shared03.fact702 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : T0Space (sp69) :=
  propLogic55 _ _ _ Shared03.fact651 Shared03.fact170 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : T1Space (OnePoint (ℕ)) :=
  propLogic2 _ _ Shared02.fact531 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact153 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic9 _ _ fact152 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact154 : TopologyByExample.TDSpace (sp58) :=
  propLogic55 _ _ _ Shared03.fact166 fact153 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact155 : T1Space (sp58) :=
  propLogic55 _ _ _ Shared03.fact141 fact152 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic41 _ _ _ Shared02.fact1552 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact157 : ¬(T2Space (sp58)) :=
  propLogic41 _ _ _ Shared01.fact917 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact158 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic9 _ _ fact152 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact159 : TopologyByExample.DSpace (sp58) :=
  propLogic55 _ _ _ Shared03.fact142 fact158 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact160 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact161 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact161 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact162 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact162 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic41 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact163 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact155 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact164 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact109 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact108 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact166 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic102 _ _ _ _ Shared03.fact642 Shared03.fact646 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
private theorem fact167 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic55 _ _ _ Shared03.fact130 fact166 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact168 : CompactSpace (OnePoint (ℕ)) :=
  propLogic5 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact169 : CompactSpace (sp58) :=
  propLogic55 _ _ _ Shared03.fact120 fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact170 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ Shared03.fact641 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact171 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic47 _ _ _ fact170 fact166 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact172 : LocallyCompactSpace (sp58) :=
  propLogic55 _ _ _ Shared03.fact129 fact171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact173 : WeaklyLocallyCompactSpace ℕ :=
  propLogic6 _ _ Shared03.fact639 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact174 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic115 _ _ _ Shared02.fact512 fact173 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact175 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic43 _ _ _ fact174 fact171 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact176 : PrespectralSpace (sp58) :=
  propLogic55 _ _ _ Shared03.fact128 fact175 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact177 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ Shared03.fact641 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact178 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic55 _ _ _ Shared03.fact705 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic12 _ _ Shared02.fact535 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℕ)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic44 _ _ _ fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic41 _ _ _ Shared01.fact923 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact182 : ¬(Finite (sp58)) :=
  propLogic41 _ _ _ Shared03.fact145 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact183 : Countable (OnePoint (ℕ)) :=
  propLogic2 _ _ Shared03.fact648 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact184 : Countable (sp58) :=
  propLogic55 _ _ _ Shared03.fact278 fact183 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact185 : ¬(FirstCountableTopology (sp58)) :=
  propLogic41 _ _ _ Shared03.fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact186 : ¬(SecondCountableTopology (sp58)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact187 : ¬(BaireSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact702 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact188 : T0Space (OnePoint (ℕ)) :=
  propLogic2 _ _ Shared03.fact651 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact189 : T0Space (sp58) :=
  propLogic55 _ _ _ Shared03.fact170 fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact190 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact191 : ¬(T1Space (sp13)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact193 : ¬(T2Space (sp13)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact194 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact195 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic44 _ _ _ fact194 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact196 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact197 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic44 _ _ _ fact196 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact198 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact199 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic44 _ _ _ fact198 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact200 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact201 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact607 Shared03.fact1775 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact202 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic55 _ _ _ Shared03.fact1626 fact201 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact203 : TopologyByExample.BSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact601 Shared00.fact1262 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact204 : TopologyByExample.BSpace (sp13) :=
  propLogic55 _ _ _ Shared03.fact195 fact203 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact205 : TopologyByExample.CSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact602 Shared00.fact1275 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact206 : TopologyByExample.CSpace (sp13) :=
  propLogic55 _ _ _ Shared03.fact196 fact205 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact207 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact51 Shared00.fact1283 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact208 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic55 _ _ _ Shared03.fact198 fact207 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact209 : ¬(CompactSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact1279 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact210 : ¬(CompactSpace (sp13)) :=
  propLogic44 _ _ _ fact209 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact211 : LocallyCompactSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact50 Shared00.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact212 : LocallyCompactSpace (sp13) :=
  propLogic55 _ _ _ Shared03.fact197 fact211 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact213 : PrespectralSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact604 Shared00.fact1281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact214 : PrespectralSpace (sp13) :=
  propLogic55 _ _ _ Shared03.fact1612 fact213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact215 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic44 _ _ _ Shared03.fact1768 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact216 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic44 _ _ _ fact215 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact1295 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact218 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic44 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact219 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact220 : ¬(Finite (sp13)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact221 : ¬(Countable (sp32)) :=
  propLogic44 _ _ _ Shared00.fact1285 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact222 : ¬(Countable (sp13)) :=
  propLogic44 _ _ _ fact221 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact223 : FirstCountableTopology (sp32) :=
  propLogic55 _ _ _ Shared03.fact68 Shared03.fact1772 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact224 : FirstCountableTopology (sp13) :=
  propLogic55 _ _ _ Shared03.fact217 fact223 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact225 : ¬(SecondCountableTopology (sp32)) :=
  propLogic44 _ _ _ Shared03.fact1778 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact226 : ¬(SecondCountableTopology (sp13)) :=
  propLogic44 _ _ _ fact225 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact227 : ¬(BaireSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact228 : ¬(BaireSpace (sp13)) :=
  propLogic44 _ _ _ fact227 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact229 : T0Space (sp32) :=
  propLogic55 _ _ _ Shared03.fact89 Shared03.fact1782 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact230 : T0Space (sp13) :=
  propLogic55 _ _ _ Shared03.fact242 fact229 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact231 : TopologyByExample.TDSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact90 Shared00.fact1305 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact232 : ¬(T1Space (sp32)) :=
  propLogic41 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact234 : ¬(T2Space (sp32)) :=
  propLogic41 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact235 : AlexandrovDiscrete (sp32) :=
  propLogic55 _ _ _ Shared03.fact49 Shared00.fact1260 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact237 : ¬(Finite (sp32)) :=
  propLogic41 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact238 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact239 : T2Space TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact238 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact240 : T1Space TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact239 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact241 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact240 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact242 : TopologyByExample.TDSpace (sp31) :=
  propLogic52 _ _ _ fact241 Shared00.fact884 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : T1Space (sp31) :=
  propLogic52 _ _ _ fact240 Shared00.fact1051 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic51 _ _ _ Shared00.fact1049 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(T2Space (sp31)) :=
  propLogic51 _ _ _ Shared00.fact1052 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact240 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact247 : TopologyByExample.DSpace (sp31) :=
  propLogic52 _ _ _ fact246 Shared00.fact868 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic51 _ _ _ Shared00.fact890 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic51 _ _ _ Shared00.fact882 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact251 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact252 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic32 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact253 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact252 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact254 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic32 _ _ _ fact240 fact253 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact255 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic49 _ _ _ fact254 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic20 _ _ _ fact241 fact254 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact257 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic49 _ _ _ fact256 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic20 _ _ _ fact241 fact254 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact259 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact260 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic49 _ _ _ fact259 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic49 _ _ _ fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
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
    have h557 : CompactSpace TopologyByExample.DoubleArrow := propLogic9 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact262 h558
    exact h557
private theorem fact264 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact265 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic33 _ _ _ fact239 fact264 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact266 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic33 _ _ _ fact265 fact264 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact267 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact266 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact268 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic52 _ _ _ fact267 Shared00.fact1048 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact269 : CompactSpace (sp31) :=
  propLogic52 _ _ _ fact263 Shared00.fact1046 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact270 : LocallyCompactSpace (sp31) :=
  propLogic52 _ _ _ fact266 Shared00.fact1050 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact271 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact238 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact272 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic142 _ _ _ _ fact239 fact271 fact264 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact273 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic43 _ _ _ fact272 fact266 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact274 : PrespectralSpace (sp31) :=
  propLogic52 _ _ _ fact273 Shared00.fact1047 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact275 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic51 _ _ _ Shared00.fact864 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact276 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact239 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact277 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact251 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic31 _ _ _ fact276 fact277 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.DoubleArrow)))
private theorem fact279 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic49 _ _ _ fact278 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic51 _ _ _ Shared00.fact1053 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact281 : ¬(Finite (sp31)) :=
  propLogic49 _ _ _ fact277 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact282 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact283 : ¬(Countable (sp31)) :=
  propLogic49 _ _ _ fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact284 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact285 : FirstCountableTopology (sp31) :=
  propLogic52 _ _ _ fact284 Shared00.fact872 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact286 : ¬(SecondCountableTopology (sp31)) :=
  propLogic49 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact287 : ¬(BaireSpace (sp31)) :=
  propLogic51 _ _ _ Shared00.fact860 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact288 : T0Space TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact240 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact289 : T0Space (sp31) :=
  propLogic52 _ _ _ fact288 Shared00.fact886 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact290 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact291 : ¬(T1Space (sp30)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact292 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact293 : ¬(T2Space (sp30)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact294 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact295 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic44 _ _ _ fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact296 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact297 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic44 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact298 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact299 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic44 _ _ _ fact298 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact300 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact301 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact1378 Shared03.fact607 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact302 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact1626 fact301 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact303 : TopologyByExample.BSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact1372 Shared03.fact601 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact304 : TopologyByExample.BSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact195 fact303 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact305 : TopologyByExample.CSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact1373 Shared03.fact602 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact306 : TopologyByExample.CSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact196 fact305 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact307 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact1352 Shared03.fact51 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact308 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact198 fact307 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact309 : ¬(CompactSpace (sp64)) :=
  propLogic41 _ _ _ Shared03.fact1345 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact310 : ¬(CompactSpace (sp30)) :=
  propLogic44 _ _ _ fact309 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact311 : LocallyCompactSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact1351 Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : LocallyCompactSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact197 fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact313 : PrespectralSpace (sp64) :=
  propLogic55 _ _ _ Shared01.fact555 Shared03.fact604 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact314 : PrespectralSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact1612 fact313 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact315 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic55 _ _ _ Shared03.fact1795 Shared03.fact603 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact316 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact766 fact315 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic41 _ _ _ Shared03.fact1367 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact318 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic44 _ _ _ fact317 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact319 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact320 : ¬(Finite (sp30)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact321 : ¬(Countable (sp64)) :=
  propLogic41 _ _ _ Shared03.fact1357 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact322 : ¬(Countable (sp30)) :=
  propLogic44 _ _ _ fact321 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact323 : FirstCountableTopology (sp64) :=
  propLogic55 _ _ _ Shared03.fact1418 Shared03.fact68 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : FirstCountableTopology (sp30) :=
  propLogic55 _ _ _ Shared03.fact217 fact323 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact325 : ¬(SecondCountableTopology (sp64)) :=
  propLogic41 _ _ _ Shared03.fact1382 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact326 : ¬(SecondCountableTopology (sp30)) :=
  propLogic44 _ _ _ fact325 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact327 : ¬(BaireSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact328 : ¬(BaireSpace (sp30)) :=
  propLogic44 _ _ _ fact327 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact329 : T0Space (sp64) :=
  propLogic55 _ _ _ Shared03.fact1388 Shared03.fact89 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact330 : T0Space (sp30) :=
  propLogic55 _ _ _ Shared03.fact242 fact329 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact331 : TopologyByExample.TDSpace (sp64) :=
  propLogic55 _ _ _ Shared01.fact567 Shared03.fact90 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact332 : ¬(T1Space (sp64)) :=
  propLogic44 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact333 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact334 : ¬(T2Space (sp64)) :=
  propLogic44 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact335 : AlexandrovDiscrete (sp64) :=
  propLogic55 _ _ _ Shared03.fact1371 Shared03.fact49 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic44 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact337 : ¬(Finite (sp64)) :=
  propLogic41 _ _ _ Shared03.fact1344 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact338 : TopologyByExample.TDSpace (sp68) :=
  propLogic55 _ _ _ fact241 Shared03.fact1044 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact339 : T1Space (sp68) :=
  propLogic55 _ _ _ fact240 Shared03.fact205 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact340 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact341 : ¬(T2Space (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact342 : TopologyByExample.DSpace (sp68) :=
  propLogic55 _ _ _ fact246 Shared03.fact206 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact343 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact344 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact345 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact346 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact347 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact348 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact349 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic55 _ _ _ fact267 Shared03.fact194 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact350 : CompactSpace (sp68) :=
  propLogic55 _ _ _ fact263 Shared03.fact1025 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact351 : LocallyCompactSpace (sp68) :=
  propLogic55 _ _ _ fact266 Shared03.fact193 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact352 : PrespectralSpace (sp68) :=
  propLogic55 _ _ _ fact273 Shared03.fact192 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact353 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact276 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact354 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic55 _ _ _ fact353 Shared02.fact422 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic41 _ _ _ fact278 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact357 : ¬(Finite (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact358 : ¬(Countable (sp68)) :=
  propLogic41 _ _ _ fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact359 : FirstCountableTopology (sp68) :=
  propLogic55 _ _ _ fact284 Shared03.fact214 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact360 : ¬(SecondCountableTopology (sp68)) :=
  propLogic41 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact361 : ¬(BaireSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact362 : T0Space (sp68) :=
  propLogic55 _ _ _ fact288 Shared03.fact241 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact363 : TopologyByExample.TDSpace (sp71) :=
  propLogic43 _ _ _ Shared02.fact540 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact364 : TopologyByExample.TDSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact1044 fact363 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact365 : T1Space (sp71) :=
  propLogic43 _ _ _ Shared02.fact531 Shared03.fact922 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact366 : T1Space (sp48) :=
  propLogic55 _ _ _ Shared03.fact205 fact365 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact367 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact368 : ¬(T2Space (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact369 : TopologyByExample.DSpace (sp71) :=
  propLogic43 _ _ _ Shared02.fact532 Shared03.fact1064 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact370 : TopologyByExample.DSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact206 fact369 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact371 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact372 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact373 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact374 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact375 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact376 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact377 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic43 _ _ _ Shared03.fact646 Shared03.fact943 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact378 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact194 fact377 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition379 : Nonempty ℕ := by
  have h783 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h783
  have h782 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h783
    exact (inferInstance))
  exact h782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h785 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h785
private theorem fact381 : ¬(CompactSpace (sp71)) :=
  have _h784 : Nonempty ℕ := condition379
  have _h786 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic41 _ _ _ Shared02.fact523 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact382 : ¬(CompactSpace (sp48)) :=
  propLogic44 _ _ _ fact381 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact383 : LocallyCompactSpace (sp71) :=
  propLogic43 _ _ _ Shared03.fact645 Shared03.fact933 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact384 : LocallyCompactSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact193 fact383 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact385 : PrespectralSpace (sp71) :=
  propLogic43 _ _ _ Shared02.fact526 Shared03.fact932 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact386 : PrespectralSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact192 fact385 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact387 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  have _h799 : Nonempty ℕ := condition379
  have _h800 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic95 _ _ _ _ _ Shared03.fact938 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact388 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic44 _ _ _ fact387 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact389 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  have _h805 : Nonempty ℕ := condition379
  have _h806 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic44 _ _ _ Shared03.fact956 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact390 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic44 _ _ _ fact389 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact391 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact392 : ¬(Finite (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact393 : ¬(Countable (sp71)) :=
  have _h815 : Nonempty ℕ := condition379
  have _h816 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic44 _ _ _ Shared03.fact945 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact394 : ¬(Countable (sp48)) :=
  propLogic44 _ _ _ fact393 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact395 : FirstCountableTopology (sp71) :=
  propLogic43 _ _ _ Shared02.fact534 Shared03.fact951 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact396 : FirstCountableTopology (sp48) :=
  propLogic55 _ _ _ Shared03.fact214 fact395 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact397 : SecondCountableTopology (sp71) :=
  propLogic43 _ _ _ Shared02.fact533 Shared03.fact950 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact398 : SecondCountableTopology (sp48) :=
  propLogic55 _ _ _ Shared03.fact213 fact397 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact399 : ¬(BaireSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact400 : T0Space (sp71) :=
  propLogic43 _ _ _ Shared03.fact651 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact401 : T0Space (sp48) :=
  propLogic55 _ _ _ Shared03.fact241 fact400 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp71)))
private theorem fact402 : TopologyByExample.TDSpace (sp74) :=
  propLogic55 _ _ _ Shared02.fact540 Shared03.fact1891 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact403 : TopologyByExample.TDSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact1044 fact402 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact404 : T1Space (sp74) :=
  propLogic55 _ _ _ Shared02.fact531 Shared03.fact1297 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact405 : T1Space (sp54) :=
  propLogic55 _ _ _ Shared03.fact205 fact404 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact407 : ¬(T2Space (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact408 : TopologyByExample.DSpace (sp74) :=
  propLogic55 _ _ _ Shared02.fact532 Shared03.fact1895 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact409 : TopologyByExample.DSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact206 fact408 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact412 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact416 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic55 _ _ _ Shared03.fact646 Shared03.fact1271 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact417 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact194 fact416 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact418 : ¬(CompactSpace (sp74)) :=
  propLogic41 _ _ _ Shared02.fact523 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact419 : ¬(CompactSpace (sp54)) :=
  propLogic44 _ _ _ fact418 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact420 : LocallyCompactSpace (sp74) :=
  propLogic55 _ _ _ Shared03.fact645 Shared03.fact1270 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact421 : LocallyCompactSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact193 fact420 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact422 : PrespectralSpace (sp74) :=
  propLogic55 _ _ _ Shared02.fact526 Shared03.fact1269 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact423 : PrespectralSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact192 fact422 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact424 : ¬(TopologyByExample.CoherentSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact1894 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact425 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic44 _ _ _ fact424 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact426 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic41 _ _ _ Shared02.fact535 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact427 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic44 _ _ _ fact426 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact428 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact429 : ¬(Finite (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact430 : Countable (sp74) :=
  propLogic55 _ _ _ Shared03.fact648 Shared03.fact1276 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact431 : Countable (sp54) :=
  propLogic55 _ _ _ Shared03.fact1018 fact430 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact432 : FirstCountableTopology (sp74) :=
  propLogic55 _ _ _ Shared02.fact534 Shared03.fact1287 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact433 : FirstCountableTopology (sp54) :=
  propLogic55 _ _ _ Shared03.fact214 fact432 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact434 : SecondCountableTopology (sp74) :=
  propLogic55 _ _ _ Shared02.fact533 Shared03.fact1275 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact435 : SecondCountableTopology (sp54) :=
  propLogic55 _ _ _ Shared03.fact213 fact434 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact436 : ¬(BaireSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact437 : T0Space (sp74) :=
  propLogic55 _ _ _ Shared03.fact651 Shared03.fact1298 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact438 : T0Space (sp54) :=
  propLogic55 _ _ _ Shared03.fact241 fact437 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp74)))
private theorem fact439 : TopologyByExample.TDSpace (sp77) :=
  propLogic87 _ _ _ Shared03.fact1044 Shared02.fact540 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact440 : T1Space (sp77) :=
  propLogic87 _ _ _ Shared03.fact205 Shared02.fact531 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact441 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact442 : ¬(T2Space (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact443 : TopologyByExample.DSpace (sp77) :=
  propLogic87 _ _ _ Shared03.fact206 Shared02.fact532 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact444 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic50 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact445 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact446 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact447 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact448 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact449 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact450 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic87 _ _ _ Shared03.fact194 Shared03.fact646 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact451 : ¬(CompactSpace (sp77)) :=
  propLogic53 _ _ _ Shared02.fact523 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact452 : LocallyCompactSpace (sp77) :=
  propLogic87 _ _ _ Shared03.fact193 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact453 : PrespectralSpace (sp77) :=
  propLogic87 _ _ _ Shared03.fact192 Shared02.fact526 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact454 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic87 _ _ _ Shared02.fact422 Shared02.fact521 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact455 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic53 _ _ _ Shared02.fact535 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact456 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact457 : ¬(Finite (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact458 : Countable (sp77) :=
  propLogic87 _ _ _ Shared03.fact1018 Shared03.fact648 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact459 : FirstCountableTopology (sp77) :=
  propLogic87 _ _ _ Shared03.fact214 Shared02.fact534 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact460 : SecondCountableTopology (sp77) :=
  propLogic87 _ _ _ Shared03.fact213 Shared02.fact533 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact461 : ¬(BaireSpace (sp77)) :=
  propLogic50 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact462 : T0Space (sp77) :=
  propLogic87 _ _ _ Shared03.fact241 Shared03.fact651 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact463 : TopologyByExample.TDSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact1044 fact153 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact464 : T1Space (sp75) :=
  propLogic87 _ _ _ Shared03.fact205 fact152 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact465 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact466 : ¬(T2Space (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact467 : TopologyByExample.DSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact206 fact158 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact468 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact469 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact470 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact471 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact472 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact473 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact474 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact194 fact166 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact475 : CompactSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact1025 fact168 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact476 : LocallyCompactSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact193 fact171 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact477 : PrespectralSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact192 fact175 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact478 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic87 _ _ _ Shared02.fact422 fact177 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact479 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic53 _ _ _ fact179 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact480 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact481 : ¬(Finite (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact482 : Countable (sp75) :=
  propLogic87 _ _ _ Shared03.fact1018 fact183 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h998 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h997 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic143 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared03.fact648 Shared03.fact639 h998
    exact h997
private theorem fact484 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ Shared02.fact530 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1001 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h996 : FirstCountableTopology (OnePoint (ℕ)) := propLogic47 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact483 fact484 h1001
    exact h996
private theorem fact486 : FirstCountableTopology (sp75) :=
  propLogic87 _ _ _ Shared03.fact214 fact485 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact487 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic144 _ _ _ _ _ _ _ _ Shared03.fact639 Shared03.fact648 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact488 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic6 _ _ fact487 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact489 : SecondCountableTopology (sp75) :=
  propLogic87 _ _ _ Shared03.fact213 fact488 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact490 : ¬(BaireSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact491 : T0Space (sp75) :=
  propLogic87 _ _ _ Shared03.fact241 fact188 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact492 : LocallyCompactSpace (sp44) :=
  propLogic52 _ _ _ Shared03.fact880 Shared03.fact1069 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact493 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp44)) :=
  propLogic16 _ _ fact492 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact494 : T1Space (sp44) :=
  propLogic52 _ _ _ Shared03.fact891 Shared03.fact1076 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact495 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1068 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact496 : ¬(T2Space (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1077 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact497 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact498 : BaireSpace (sp44) :=
  propLogic52 _ _ _ Shared03.fact859 Shared03.fact1057 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact499 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp36)) :=
  propLogic16 _ _ fact2 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact500 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1088 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact501 : ¬(T2Space (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1097 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact502 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1098 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact503 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1092 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact504 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1074 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact505 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1090 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact506 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1075 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact507 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1077 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact508 : LocallyCompactSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact126 Shared01.fact1089 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact509 : ¬(PrespectralSpace (sp37)) :=
  propLogic49 _ _ _ Shared03.fact123 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact510 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic49 _ _ _ Shared03.fact115 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact511 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic49 _ _ _ Shared03.fact152 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact512 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact513 : ¬(Finite (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1086 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact514 : ¬(FirstCountableTopology (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1087 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact515 : ¬(SecondCountableTopology (sp37)) :=
  propLogic51 _ _ _ Shared01.fact1091 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact516 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact517 : ¬(T1Space (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1851 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1068 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact519 : ¬(T2Space (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1077 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact520 : TopologyByExample.DSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact1152 Shared03.fact1065 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact521 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1078 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact522 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1073 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1054 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1071 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1055 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1058 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact527 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact990 Shared03.fact1062 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact528 : CompactSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact987 Shared03.fact1060 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact529 : LocallyCompactSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact980 Shared03.fact1069 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact530 : PrespectralSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact979 Shared03.fact1061 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact531 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1059 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1070 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1079 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact534 : ¬(Finite (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1066 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact535 : ¬(Countable (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1063 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact536 : ¬(FirstCountableTopology (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1067 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact537 : ¬(SecondCountableTopology (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1072 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact538 : BaireSpace (sp27) :=
  propLogic52 _ _ _ Shared01.fact1329 Shared03.fact1057 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
private theorem fact539 : T0Space (sp27) :=
  propLogic52 _ _ _ Shared03.fact1003 Shared03.fact1075 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition540 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1111 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1111
private theorem fact541 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1110 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1112 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition540
  propLogic50 _ _ _ Shared03.fact325 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact542 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1115 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition540
  propLogic54 _ _ _ _ _ Shared03.fact379 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact543 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1119 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1120 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition540
  propLogic50 _ _ _ Shared03.fact335 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact544 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1123 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1124 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition540
  propLogic50 _ _ _ Shared03.fact334 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1127 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1128 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition540
  propLogic53 _ _ _ Shared03.fact628 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact546 : ¬(Finite (sp51)) :=
  have _h1131 : Nonempty (CofiniteTopology ℝ) := condition56
  have _h1132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition540
  propLogic50 _ _ _ Shared03.fact367 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact547 : ¬(SecondCountableTopology (sp51)) :=
  have _h1135 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition540
  propLogic12 _ _ Shared03.fact366 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact548 : TopologyByExample.TDSpace (sp25) :=
  propLogic16 _ _ fact5 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition549 : Nonempty ℝ := by
  have h1142 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition550 : Nonempty (ℝ × ℝ) := by
  have h1143 : Nonempty ℝ := condition549
  let : Nonempty ℝ := h1143
  have h1144 : Nonempty ℝ := condition549
  let : Nonempty ℝ := h1144
  have h1141 : Nonempty (ℝ × ℝ) := inferInstance
  exact h1141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition551 : Nonempty (sp52) := by
  have h1145 : Nonempty (ℝ × ℝ) := condition550
  let : Nonempty (ℝ × ℝ) := h1145
  have h1140 : Nonempty (sp52) := inferInstance
  exact h1140
private theorem fact552 : ¬(T1Space (sp25)) :=
  have _h1146 : Nonempty (sp52) := condition551
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1149 : Nonempty (sp52) := condition551
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact554 : ¬(T2Space (sp25)) :=
  have _h1152 : Nonempty (sp52) := condition551
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact555 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic18 _ _ fact9 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic18 _ _ fact10 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic18 _ _ fact11 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic15 _ _ fact12 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact559 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic46 _ _ _ fact13 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact560 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic18 _ _ fact14 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact561 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic18 _ _ fact15 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact562 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic16 _ _ fact16 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact563 : ¬(CompactSpace (sp25)) :=
  propLogic18 _ _ fact17 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact564 : LocallyCompactSpace (sp25) :=
  propLogic16 _ _ fact18 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact565 : ¬(PrespectralSpace (sp25)) :=
  propLogic18 _ _ fact19 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact566 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic16 _ _ fact20 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic18 _ _ fact21 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1181 : Nonempty (sp52) := condition551
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact569 : ¬(Finite (sp25)) :=
  propLogic18 _ _ fact23 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact570 : ¬(Countable (sp25)) :=
  propLogic18 _ _ fact24 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact571 : ¬(FirstCountableTopology (sp25)) :=
  propLogic18 _ _ fact25 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact572 : ¬(SecondCountableTopology (sp25)) :=
  propLogic18 _ _ fact26 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact573 : BaireSpace (sp25) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact574 : T0Space (sp25) :=
  propLogic16 _ _ fact28 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact575 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic51 _ _ _ Shared01.fact1093 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact576 : ¬(T1Space (sp53)) :=
  propLogic51 _ _ _ Shared01.fact1096 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic51 _ _ _ Shared01.fact1088 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact578 : ¬(T2Space (sp53)) :=
  propLogic51 _ _ _ Shared01.fact1097 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact579 : TopologyByExample.DSpace (sp53) :=
  propLogic52 _ _ _ Shared03.fact874 Shared01.fact1085 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact580 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic51 _ _ _ Shared01.fact1098 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic51 _ _ _ Shared01.fact1092 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact583 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact584 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact585 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact586 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic52 _ _ _ Shared03.fact869 Shared01.fact1083 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact587 : ¬(CompactSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact588 : LocallyCompactSpace (sp53) :=
  propLogic52 _ _ _ Shared03.fact880 Shared01.fact1089 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact589 : ¬(PrespectralSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact590 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic52 _ _ _ Shared03.fact865 Shared01.fact1079 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact591 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact592 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact593 : ¬(Finite (sp53)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact594 : ¬(Countable (sp53)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact595 : ¬(FirstCountableTopology (sp53)) :=
  propLogic51 _ _ _ Shared01.fact1087 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact596 : ¬(SecondCountableTopology (sp53)) :=
  propLogic51 _ _ _ Shared01.fact1091 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact597 : BaireSpace (sp53) :=
  propLogic52 _ _ _ Shared03.fact859 Shared01.fact1076 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact598 : T0Space (sp53) :=
  propLogic52 _ _ _ Shared03.fact890 Shared01.fact1094 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact599 : TopologyByExample.TDSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact888 Shared01.fact776 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact600 : ¬(T1Space (sp59)) :=
  propLogic44 _ _ _ Shared01.fact778 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact601 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact771 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact602 : ¬(T2Space (sp59)) :=
  propLogic44 _ _ _ Shared01.fact779 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact603 : TopologyByExample.DSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact874 Shared01.fact767 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact604 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact780 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact605 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact775 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact606 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic44 _ _ _ Shared01.fact759 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact607 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact773 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact608 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact760 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact609 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact762 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact610 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact869 Shared01.fact765 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact611 : ¬(CompactSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact612 : LocallyCompactSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact880 Shared01.fact772 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact613 : ¬(PrespectralSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact614 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact865 Shared01.fact763 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact616 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact781 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact617 : ¬(Finite (sp59)) :=
  propLogic44 _ _ _ Shared01.fact768 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact618 : ¬(Countable (sp59)) :=
  propLogic44 _ _ _ Shared01.fact766 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact619 : ¬(FirstCountableTopology (sp59)) :=
  propLogic44 _ _ _ Shared01.fact769 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact620 : ¬(SecondCountableTopology (sp59)) :=
  propLogic44 _ _ _ Shared01.fact774 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact621 : BaireSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact859 Shared01.fact761 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact622 : T0Space (sp59) :=
  propLogic55 _ _ _ Shared03.fact890 Shared01.fact777 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact623 : TopologyByExample.TDSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact888 Shared03.fact378 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact624 : T1Space (sp76) :=
  propLogic55 _ _ _ Shared03.fact891 Shared03.fact330 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact625 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic44 _ _ _ Shared01.fact434 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact626 : ¬(T2Space (sp76)) :=
  propLogic44 _ _ _ Shared01.fact438 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact627 : TopologyByExample.DSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact874 Shared03.fact331 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact628 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact332 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact629 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact333 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact630 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic44 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact631 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact632 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact335 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact633 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact334 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact634 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact354 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact635 : ¬(CompactSpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact636 : LocallyCompactSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact353 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact637 : ¬(PrespectralSpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact638 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact865 Shared01.fact424 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact639 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact640 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic44 _ _ _ Shared01.fact440 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact641 : ¬(Finite (sp76)) :=
  propLogic44 _ _ _ Shared03.fact367 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact642 : ¬(Countable (sp76)) :=
  propLogic44 _ _ _ Shared03.fact359 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact643 : ¬(FirstCountableTopology (sp76)) :=
  propLogic44 _ _ _ Shared03.fact324 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact644 : ¬(SecondCountableTopology (sp76)) :=
  propLogic44 _ _ _ Shared03.fact366 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact645 : BaireSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact859 Shared03.fact1056 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact646 : T0Space (sp76) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact392 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact647 : TopologyByExample.TDSpace (sp60) :=
  propLogic16 _ _ fact623 («conditional_rule.open-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition648 : Nonempty (sp76) := by
  have h1343 : Nonempty (ℝ × ℝ) := condition550
  let : Nonempty (ℝ × ℝ) := h1343
  have h1342 : Nonempty (sp76) := inferInstance
  exact h1342
private theorem fact649 : ¬(T1Space (sp60)) :=
  have _h1344 : Nonempty (sp76) := condition648
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact650 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1347 : Nonempty (sp76) := condition648
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact651 : ¬(T2Space (sp60)) :=
  have _h1350 : Nonempty (sp76) := condition648
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact652 : TopologyByExample.DSpace (sp60) :=
  propLogic16 _ _ fact627 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact653 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic18 _ _ fact628 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact654 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic18 _ _ fact629 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact655 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic18 _ _ fact630 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact656 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic18 _ _ fact631 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic18 _ _ fact632 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact658 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic18 _ _ fact633 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact659 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic16 _ _ fact634 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact660 : CompactSpace (sp60) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact661 : LocallyCompactSpace (sp60) :=
  propLogic16 _ _ fact636 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact662 : ¬(PrespectralSpace (sp60)) :=
  propLogic18 _ _ fact637 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact663 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic16 _ _ fact638 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic18 _ _ fact639 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1379 : Nonempty (sp76) := condition648
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact666 : ¬(Finite (sp60)) :=
  propLogic18 _ _ fact641 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact667 : ¬(Countable (sp60)) :=
  propLogic18 _ _ fact642 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact668 : ¬(FirstCountableTopology (sp60)) :=
  propLogic18 _ _ fact643 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact669 : ¬(SecondCountableTopology (sp60)) :=
  propLogic18 _ _ fact644 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact670 : BaireSpace (sp60) :=
  propLogic16 _ _ fact645 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact671 : T0Space (sp60) :=
  propLogic16 _ _ fact646 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact672 : TopologyByExample.TDSpace (sp8) :=
  propLogic16 _ _ fact29 («conditional_rule.closed-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition673 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1398 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition674 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h1399 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition673
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1399
  have h1397 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h1397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition675 : Nonempty (sp17) := by
  have h1400 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition674
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1400
  have h1396 : Nonempty (sp17) := inferInstance
  exact h1396
private theorem fact676 : ¬(T1Space (sp8)) :=
  have _h1401 : Nonempty (sp17) := condition675
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact677 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1404 : Nonempty (sp17) := condition675
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact678 : ¬(T2Space (sp8)) :=
  have _h1407 : Nonempty (sp17) := condition675
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact679 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic18 _ _ fact33 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact680 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic18 _ _ fact34 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact681 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic18 _ _ fact35 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact682 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic15 _ _ fact36 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact683 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic46 _ _ _ fact37 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact684 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic18 _ _ fact38 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact685 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic18 _ _ fact39 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact686 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic16 _ _ fact40 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact687 : CompactSpace (sp8) :=
  propLogic16 _ _ fact41 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact688 : LocallyCompactSpace (sp8) :=
  propLogic16 _ _ fact42 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact689 : PrespectralSpace (sp8) :=
  propLogic16 _ _ fact43 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact690 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic16 _ _ fact44 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact691 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic18 _ _ fact45 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact692 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1436 : Nonempty (sp17) := condition675
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact693 : ¬(Finite (sp8)) :=
  propLogic18 _ _ fact47 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact694 : ¬(Countable (sp8)) :=
  propLogic18 _ _ fact48 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact695 : ¬(FirstCountableTopology (sp8)) :=
  propLogic18 _ _ fact49 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact696 : ¬(SecondCountableTopology (sp8)) :=
  propLogic18 _ _ fact50 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact697 : BaireSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact698 : T0Space (sp8) :=
  propLogic16 _ _ fact52 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact699 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1093 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact700 : ¬(T1Space (sp18)) :=
  propLogic49 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact701 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic49 _ _ _ Shared00.fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact702 : ¬(T2Space (sp18)) :=
  propLogic49 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact703 : TopologyByExample.DSpace (sp18) :=
  propLogic52 _ _ _ Shared03.fact1092 Shared01.fact1085 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact704 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1098 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact705 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1092 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact706 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1074 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact707 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1090 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact708 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1075 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact709 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1077 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact710 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic52 _ _ _ Shared03.fact1104 Shared01.fact1083 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact711 : CompactSpace (sp18) :=
  propLogic52 _ _ _ Shared03.fact1090 Shared01.fact1081 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact712 : LocallyCompactSpace (sp18) :=
  propLogic52 _ _ _ Shared00.fact706 Shared01.fact1089 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact713 : PrespectralSpace (sp18) :=
  propLogic52 _ _ _ Shared00.fact685 Shared01.fact1082 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact714 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic52 _ _ _ Shared03.fact1453 Shared01.fact1079 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact715 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic49 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact716 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic49 _ _ _ Shared00.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact717 : ¬(Finite (sp18)) :=
  propLogic49 _ _ _ Shared00.fact695 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact718 : ¬(Countable (sp18)) :=
  propLogic49 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact719 : ¬(FirstCountableTopology (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1087 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact720 : ¬(SecondCountableTopology (sp18)) :=
  propLogic49 _ _ _ Shared03.fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact721 : BaireSpace (sp18) :=
  propLogic52 _ _ _ Shared03.fact1083 Shared01.fact1076 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact722 : T0Space (sp18) :=
  propLogic52 _ _ _ Shared03.fact1115 Shared01.fact1094 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact723 : TopologyByExample.TDSpace (sp38) :=
  propLogic55 _ _ _ Shared03.fact1448 Shared03.fact378 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact724 : ¬(T1Space (sp38)) :=
  propLogic41 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact725 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic44 _ _ _ Shared01.fact434 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact726 : ¬(T2Space (sp38)) :=
  propLogic44 _ _ _ Shared01.fact438 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact727 : TopologyByExample.DSpace (sp38) :=
  propLogic55 _ _ _ Shared03.fact1092 Shared03.fact331 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact728 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact332 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact729 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact333 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact730 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic44 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact731 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact732 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact733 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact734 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic55 _ _ _ Shared03.fact1104 Shared03.fact354 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact735 : CompactSpace (sp38) :=
  propLogic55 _ _ _ Shared03.fact1090 Shared03.fact345 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact736 : LocallyCompactSpace (sp38) :=
  propLogic55 _ _ _ Shared00.fact706 Shared03.fact353 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact737 : PrespectralSpace (sp38) :=
  propLogic55 _ _ _ Shared00.fact685 Shared03.fact352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact738 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic55 _ _ _ Shared03.fact1453 Shared01.fact424 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact739 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic41 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact740 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic44 _ _ _ Shared01.fact440 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact741 : ¬(Finite (sp38)) :=
  propLogic44 _ _ _ Shared03.fact367 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact742 : ¬(Countable (sp38)) :=
  propLogic44 _ _ _ Shared03.fact359 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact743 : ¬(FirstCountableTopology (sp38)) :=
  propLogic44 _ _ _ Shared03.fact324 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact744 : ¬(SecondCountableTopology (sp38)) :=
  propLogic44 _ _ _ Shared03.fact366 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact745 : BaireSpace (sp38) :=
  propLogic55 _ _ _ Shared03.fact1083 Shared03.fact1056 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact746 : T0Space (sp38) :=
  propLogic55 _ _ _ Shared03.fact1115 Shared03.fact392 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact747 : TopologyByExample.TDSpace (sp35) :=
  propLogic16 _ _ Shared03.fact389 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition748 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1551 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition749 : Nonempty (sp66) := by
  have h1550 : Nonempty (CofiniteTopology ℝ) := condition56
  let : Nonempty (CofiniteTopology ℝ) := h1550
  have h1552 : Nonempty TopologyByExample.NatUpperSpace := condition748
  let : Nonempty TopologyByExample.NatUpperSpace := h1552
  have h1549 : Nonempty (sp66) := inferInstance
  exact h1549
private theorem fact750 : ¬(T1Space (sp35)) :=
  have _h1553 : Nonempty (sp66) := condition749
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1556 : Nonempty (sp66) := condition749
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact752 : ¬(T2Space (sp35)) :=
  have _h1559 : Nonempty (sp66) := condition749
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact753 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic18 _ _ Shared03.fact363 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic18 _ _ Shared03.fact398 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact755 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic18 _ _ Shared03.fact386 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact756 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic15 _ _ Shared03.fact327 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic46 _ _ _ Shared03.fact380 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic18 _ _ Shared03.fact336 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic18 _ _ Shared03.fact340 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact760 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic16 _ _ Shared03.fact355 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact761 : CompactSpace (sp35) :=
  propLogic16 _ _ Shared03.fact346 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact762 : LocallyCompactSpace (sp35) :=
  propLogic16 _ _ Shared00.fact1108 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact763 : PrespectralSpace (sp35) :=
  propLogic16 _ _ Shared00.fact1093 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact764 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic16 _ _ Shared00.fact1089 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact765 : TopologicalSpace.NoetherianSpace (sp35) :=
  propLogic16 _ _ Shared00.fact1088 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1588 : Nonempty (sp66) := condition749
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact767 : ¬(Finite (sp35)) :=
  propLogic18 _ _ Shared03.fact368 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact768 : ¬(Countable (sp35)) :=
  propLogic18 _ _ Shared03.fact360 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact769 : ¬(FirstCountableTopology (sp35)) :=
  propLogic18 _ _ Shared03.fact371 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact770 : ¬(SecondCountableTopology (sp35)) :=
  propLogic18 _ _ Shared03.fact383 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact771 : BaireSpace (sp35) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact772 : T0Space (sp35) :=
  propLogic16 _ _ Shared03.fact393 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact773 : T2Space TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact774 : T1Space TopologyByExample.CohenModifiedPlank :=
  propLogic9 _ _ fact773 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact775 : TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank :=
  propLogic9 _ _ fact774 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact776 : TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank :=
  propLogic9 _ _ fact773 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact777 : TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank :=
  propLogic9 _ _ fact774 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact778 : TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank :=
  propLogic6 _ _ fact776 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact779 : TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank :=
  propLogic9 _ _ fact773 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact780 : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
private theorem fact781 : ¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact782 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank) :=
  propLogic20 _ _ _ fact775 fact781 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact783 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
private theorem fact784 : ¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact785 : ¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact784 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact786 : ¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact785 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact787 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic30 _ _ _ fact779 fact784 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact788 : ¬(CompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact789 : ¬(PrespectralSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact784 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact790 : TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank :=
  propLogic9 _ _ fact776 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact791 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact788 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact792 : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact793 : ¬(Countable TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_countable
private theorem fact794 : ¬(Finite TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact795 : ¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact780 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact796 : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank := TopologyByExample.CohenModifiedPlank.scatteredSpace
private theorem fact797 : BaireSpace TopologyByExample.CohenModifiedPlank :=
  propLogic9 _ _ fact796 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact798 : T0Space TopologyByExample.CohenModifiedPlank :=
  propLogic6 _ _ fact796 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact799 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact800 : ¬(T1Space (sp11)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact801 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact802 : ¬(T2Space (sp11)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact803 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic44 _ _ _ Shared00.fact1667 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact804 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic44 _ _ _ Shared00.fact1682 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact805 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic44 _ _ _ Shared00.fact1677 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact806 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact807 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact1626 Shared00.fact1675 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact808 : TopologyByExample.BSpace (sp24) :=
  propLogic55 _ _ _ Shared02.fact726 Shared00.fact1262 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact809 : TopologyByExample.BSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact195 fact808 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact810 : TopologyByExample.CSpace (sp24) :=
  propLogic55 _ _ _ Shared02.fact728 Shared00.fact1275 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact811 : TopologyByExample.CSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact196 fact810 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact812 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact198 Shared00.fact1665 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact813 : ¬(CompactSpace (sp11)) :=
  propLogic44 _ _ _ Shared00.fact1662 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact814 : LocallyCompactSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact197 Shared00.fact1673 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact815 : PrespectralSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact1612 Shared00.fact1664 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact816 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic44 _ _ _ Shared00.fact1661 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact817 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic44 _ _ _ Shared00.fact1674 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact818 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact819 : ¬(Finite (sp11)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact820 : ¬(Countable (sp11)) :=
  propLogic44 _ _ _ Shared00.fact1666 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact821 : FirstCountableTopology (sp11) :=
  propLogic55 _ _ _ Shared03.fact217 Shared00.fact1670 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact822 : ¬(SecondCountableTopology (sp11)) :=
  propLogic44 _ _ _ Shared00.fact1676 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact823 : BaireSpace (sp11) :=
  propLogic55 _ _ _ Shared02.fact714 Shared00.fact1660 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact824 : T0Space (sp11) :=
  propLogic55 _ _ _ Shared03.fact242 Shared00.fact1678 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact825 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact826 : ¬(T1Space (sp29)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact827 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact828 : ¬(T2Space (sp29)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact829 : TopologyByExample.DSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact207 Shared00.fact1288 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact830 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact797 Shared00.fact1309 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact831 : TopologyByExample.SoberSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact796 Shared00.fact1302 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact832 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact833 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact1626 Shared03.fact1775 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact834 : TopologyByExample.BSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact195 Shared00.fact1262 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact835 : TopologyByExample.CSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact196 Shared00.fact1275 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact836 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact198 Shared00.fact1283 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact837 : ¬(CompactSpace (sp29)) :=
  propLogic44 _ _ _ Shared00.fact1279 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact838 : LocallyCompactSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact197 Shared00.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact839 : PrespectralSpace (sp29) :=
  propLogic55 _ _ _ Shared03.fact1612 Shared00.fact1281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact840 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact1768 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact841 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic44 _ _ _ Shared00.fact1295 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact842 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact843 : ¬(Finite (sp29)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact844 : ¬(Countable (sp29)) :=
  propLogic44 _ _ _ Shared00.fact1285 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact845 : FirstCountableTopology (sp29) :=
  propLogic55 _ _ _ Shared03.fact217 Shared03.fact1772 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact846 : ¬(SecondCountableTopology (sp29)) :=
  propLogic44 _ _ _ Shared03.fact1778 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact847 : BaireSpace (sp29) :=
  propLogic55 _ _ _ Shared02.fact714 Shared00.fact1273 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact848 : T0Space (sp29) :=
  propLogic55 _ _ _ Shared03.fact242 Shared03.fact1782 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact849 : TopologyByExample.TDSpace (sp24) :=
  propLogic55 _ _ _ Shared02.fact748 Shared00.fact1305 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact850 : AlexandrovDiscrete (sp24) :=
  propLogic55 _ _ _ Shared03.fact1353 Shared00.fact1260 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact851 : TopologyByExample.TDSpace (sp45) :=
  propLogic55 _ _ _ fact241 Shared03.fact962 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact852 : T1Space (sp45) :=
  propLogic55 _ _ _ fact240 Shared03.fact922 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact853 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact953 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact854 : ¬(T2Space (sp45)) :=
  propLogic44 _ _ _ Shared03.fact967 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact855 : TopologyByExample.DSpace (sp45) :=
  propLogic55 _ _ _ fact246 Shared03.fact1064 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact856 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact276 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact857 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic55 _ _ _ fact856 Shared03.fact935 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact858 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ fact239 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact859 : TopologyByExample.SoberSpace (sp45) :=
  propLogic55 _ _ _ fact858 Shared03.fact934 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact860 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic44 _ _ _ Shared03.fact925 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact861 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact958 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact862 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact930 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact863 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact929 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact864 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic55 _ _ _ fact267 Shared03.fact943 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact865 : CompactSpace (sp45) :=
  propLogic55 _ _ _ fact263 Shared03.fact940 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact866 : LocallyCompactSpace (sp45) :=
  propLogic55 _ _ _ fact266 Shared03.fact933 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact867 : PrespectralSpace (sp45) :=
  propLogic55 _ _ _ fact273 Shared03.fact932 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact868 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact938 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact956 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact923 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact871 : ¬(Finite (sp45)) :=
  propLogic44 _ _ _ Shared03.fact948 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact872 : ¬(Countable (sp45)) :=
  propLogic44 _ _ _ Shared03.fact945 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact873 : FirstCountableTopology (sp45) :=
  propLogic55 _ _ _ fact284 Shared03.fact951 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact874 : ¬(SecondCountableTopology (sp45)) :=
  propLogic41 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact875 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact876 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic33 _ _ _ fact875 fact265 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact877 : BaireSpace (sp45) :=
  propLogic55 _ _ _ fact876 Shared02.fact996 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact878 : T0Space (sp45) :=
  propLogic55 _ _ _ fact288 Shared03.fact964 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact880 : ¬(T1Space (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact882 : ¬(T2Space (sp23)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact883 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact1360 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact1394 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact885 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact1387 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact887 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact1626 Shared03.fact1380 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact888 : TopologyByExample.BSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1372 Shared02.fact726 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact889 : TopologyByExample.BSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact195 fact888 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact890 : TopologyByExample.CSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1373 Shared02.fact728 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact891 : TopologyByExample.CSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact196 fact890 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact892 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact198 Shared03.fact1356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact893 : ¬(CompactSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact1346 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact894 : LocallyCompactSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact197 Shared03.fact1366 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact895 : PrespectralSpace (sp56) :=
  propLogic55 _ _ _ Shared01.fact555 Shared03.fact1545 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact896 : PrespectralSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact1612 fact895 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact897 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1795 Shared03.fact1798 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact898 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact766 fact897 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact899 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact1368 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact900 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact901 : ¬(Finite (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact902 : ¬(Countable (sp23)) :=
  propLogic44 _ _ _ Shared03.fact1358 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact903 : FirstCountableTopology (sp56) :=
  propLogic55 _ _ _ Shared03.fact1418 Shared03.fact1555 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact904 : FirstCountableTopology (sp23) :=
  propLogic55 _ _ _ Shared03.fact217 fact903 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact905 : ¬(SecondCountableTopology (sp23)) :=
  propLogic44 _ _ _ Shared03.fact1383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact906 : BaireSpace (sp23) :=
  propLogic55 _ _ _ Shared02.fact714 Shared03.fact1343 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact907 : T0Space (sp23) :=
  propLogic55 _ _ _ Shared03.fact242 Shared03.fact1389 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact908 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic50 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact909 : ¬(T1Space (sp61)) :=
  propLogic50 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact910 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic50 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact911 : ¬(T2Space (sp61)) :=
  propLogic50 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact912 : TopologyByExample.DSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact207 Shared03.fact1377 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact913 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact797 Shared01.fact568 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact914 : TopologyByExample.SoberSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact796 Shared01.fact565 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact915 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic50 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact916 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact1626 Shared03.fact1378 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact917 : TopologyByExample.BSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact195 Shared03.fact1372 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact918 : TopologyByExample.CSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact196 Shared03.fact1373 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact919 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact198 Shared03.fact1352 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact920 : ¬(CompactSpace (sp61)) :=
  propLogic53 _ _ _ Shared03.fact1345 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact921 : LocallyCompactSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact197 Shared03.fact1351 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact922 : PrespectralSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact1612 Shared01.fact555 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact923 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact766 Shared03.fact1795 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact924 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic53 _ _ _ Shared03.fact1367 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact925 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic50 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact926 : ¬(Finite (sp61)) :=
  propLogic53 _ _ _ Shared03.fact1344 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact927 : ¬(Countable (sp61)) :=
  propLogic53 _ _ _ Shared03.fact1357 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact928 : FirstCountableTopology (sp61) :=
  propLogic87 _ _ _ Shared03.fact217 Shared03.fact1418 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact929 : ¬(SecondCountableTopology (sp61)) :=
  propLogic53 _ _ _ Shared03.fact1382 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact930 : BaireSpace (sp61) :=
  propLogic87 _ _ _ Shared02.fact714 Shared03.fact1341 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact931 : T0Space (sp61) :=
  propLogic87 _ _ _ Shared03.fact242 Shared03.fact1388 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact932 : TopologyByExample.TDSpace (sp56) :=
  propLogic55 _ _ _ Shared01.fact567 Shared02.fact748 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact933 : AlexandrovDiscrete (sp56) :=
  propLogic55 _ _ _ Shared03.fact1371 Shared03.fact1353 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact934 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h1913 : Nonempty ℕ := condition379
  have _h1914 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic96 _ _ _ Shared03.fact953 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact935 : ¬(T2Space (sp71)) :=
  have _h1917 : Nonempty ℕ := condition379
  have _h1918 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic44 _ _ _ Shared03.fact967 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact936 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic43 _ _ _ Shared02.fact541 Shared03.fact935 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact937 : TopologyByExample.SoberSpace (sp71) :=
  propLogic43 _ _ _ Shared02.fact538 Shared03.fact934 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact938 : ¬(AlexandrovDiscrete (sp71)) :=
  have _h1925 : Nonempty ℕ := condition379
  have _h1926 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic44 _ _ _ Shared03.fact925 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  have _h1929 : Nonempty ℕ := condition379
  have _h1930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic48 _ _ _ _ _ Shared03.fact958 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact940 : ¬(TopologyByExample.BSpace (sp71)) :=
  have _h1933 : Nonempty ℕ := condition379
  have _h1934 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic44 _ _ _ Shared03.fact930 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact941 : ¬(TopologyByExample.CSpace (sp71)) :=
  have _h1937 : Nonempty ℕ := condition379
  have _h1938 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic44 _ _ _ Shared03.fact929 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact942 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h1941 : Nonempty ℕ := condition379
  have _h1942 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic44 _ _ _ Shared03.fact923 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact943 : ¬(Finite (sp71)) :=
  have _h1945 : Nonempty ℕ := condition379
  have _h1946 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic44 _ _ _ Shared03.fact948 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact944 : BaireSpace (sp71) :=
  have _h1949 : Nonempty ℕ := condition379
  have _h1950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition380
  propLogic94 _ _ _ _ _ _ _ Shared02.fact516 Shared03.fact933 Shared03.fact935 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact945 : TopologyByExample.TDSpace (sp26) :=
  propLogic16 _ _ fact403 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition946 : Nonempty (sp54) := by
  have h1956 : Nonempty (CofiniteTopology ℕ) := condition55
  let : Nonempty (CofiniteTopology ℕ) := h1956
  have h1955 : Nonempty (sp54) := inferInstance
  exact h1955
private theorem fact947 : ¬(T1Space (sp26)) :=
  have _h1957 : Nonempty (sp54) := condition946
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact948 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1960 : Nonempty (sp54) := condition946
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact949 : ¬(T2Space (sp26)) :=
  have _h1963 : Nonempty (sp54) := condition946
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact950 : TopologyByExample.DSpace (sp26) :=
  propLogic16 _ _ fact409 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact951 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic18 _ _ fact410 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact952 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic18 _ _ fact411 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact953 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic15 _ _ fact412 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact954 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic46 _ _ _ fact413 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact955 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ fact414 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact956 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic18 _ _ fact415 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact957 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic16 _ _ fact417 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact958 : ¬(CompactSpace (sp26)) :=
  propLogic18 _ _ fact419 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact959 : LocallyCompactSpace (sp26) :=
  propLogic16 _ _ fact421 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact960 : PrespectralSpace (sp26) :=
  propLogic16 _ _ fact423 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact961 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic18 _ _ fact425 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact962 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ fact427 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact963 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1992 : Nonempty (sp54) := condition946
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact964 : ¬(Finite (sp26)) :=
  propLogic18 _ _ fact429 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact965 : Countable (sp26) :=
  propLogic16 _ _ fact431 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact966 : FirstCountableTopology (sp26) :=
  propLogic16 _ _ fact433 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact967 : SecondCountableTopology (sp26) :=
  propLogic16 _ _ fact435 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact968 : BaireSpace (sp26) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact969 : T0Space (sp26) :=
  propLogic16 _ _ fact438 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact970 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact1896 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact971 : ¬(T2Space (sp74)) :=
  propLogic44 _ _ _ Shared03.fact1900 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact972 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic55 _ _ _ Shared02.fact541 Shared03.fact1902 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact973 : TopologyByExample.SoberSpace (sp74) :=
  propLogic55 _ _ _ Shared02.fact538 Shared03.fact1899 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact974 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic44 _ _ _ Shared03.fact1890 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact975 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact1898 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact976 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact1893 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact977 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact1892 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact978 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact1903 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact979 : ¬(Finite (sp74)) :=
  propLogic41 _ _ _ Shared02.fact522 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact980 : BaireSpace (sp74) :=
  propLogic55 _ _ _ Shared02.fact516 Shared03.fact1260 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact981 : TopologyByExample.TDSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact589 fact153 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact982 : ¬(T1Space (sp70)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact984 : ¬(T2Space (sp70)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact985 : TopologyByExample.DSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact573 fact158 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact986 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ Shared03.fact641 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact987 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact593 fact986 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact988 : TopologyByExample.SoberSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact587 fact170 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact989 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic15 _ _ Shared02.fact523 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact990 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic32 _ _ _ fact152 fact989 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact991 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic44 _ _ _ fact990 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact992 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic20 _ _ _ fact153 fact990 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact993 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic44 _ _ _ fact992 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact994 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic20 _ _ _ fact153 fact990 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact995 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic1 _ _ fact994 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic44 _ _ _ fact995 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic44 _ _ _ fact994 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact571 fact166 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact999 : ¬(CompactSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1000 : LocallyCompactSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact570 fact171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1001 : PrespectralSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact568 fact175 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1002 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact564 fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1005 : ¬(Finite (sp70)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1006 : Countable (sp70) :=
  propLogic55 _ _ _ Shared03.fact572 fact183 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1007 : FirstCountableTopology (sp70) :=
  propLogic55 _ _ _ Shared03.fact575 fact485 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1008 : SecondCountableTopology (sp70) :=
  propLogic55 _ _ _ Shared03.fact585 fact488 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1009 : BaireSpace (OnePoint (ℕ)) :=
  propLogic76 _ _ Shared02.fact516 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1010 : BaireSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact561 fact1009 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1011 : T0Space (sp70) :=
  propLogic55 _ _ _ Shared03.fact586 fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1012 : TopologyByExample.TDSpace (sp72) :=
  propLogic16 _ _ fact153 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1013 : PreconnectedSpace (sp72) :=
  propLogic5 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1014 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ Shared03.fact650 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1015 : TopologyByExample.ScatteredSpace (sp72) :=
  propLogic16 _ _ fact1014 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1016 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic21 _ _ _ fact1014 fact152 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1017 : TopologyByExample.HasDispersionPoint (sp72) :=
  propLogic145 _ _ fact1016 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1018 : TopologyByExample.HasIsolatedPoint (sp72) :=
  propLogic146 _ _ _ fact1015 fact1017 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp72)) (h2 := h2))
private theorem fact1019 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic4 _ _ _ Shared03.fact639 Shared02.fact522 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
private theorem fact1020 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint (ℕ))) :=
  propLogic12 _ _ fact1019 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (ℕ)))
private theorem fact1021 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp72)) :=
  propLogic18 _ _ fact1020 («conditional_rule.open-extension-abelian-homeo» (X := (OnePoint (ℕ))))
private theorem fact1022 : ¬(Subsingleton (sp72)) :=
  propLogic3 _ _ fact1021 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (sp72)))
private theorem fact1023 : ¬(T1Space (sp72)) :=
  propLogic88 _ _ _ _ fact1013 fact1018 fact1022 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp72)))
private theorem fact1024 : PrespectralSpace (sp72) :=
  propLogic16 _ _ fact175 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1025 : ExtremallyDisconnected ℕ :=
  propLogic6 _ _ Shared03.fact639 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
private theorem fact1026 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic37 _ _ _ fact1025 Shared03.fact641 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
private theorem fact1027 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic6 _ _ fact1026 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
private theorem fact1028 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact1027 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (ℕ)))
private theorem fact1029 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic20 _ _ _ fact1028 fact989 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1030 : ¬(LocallyPathConnectedSpace (sp72)) :=
  propLogic18 _ _ fact1029 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1031 : ¬(IndiscreteTopology (sp72)) :=
  propLogic1 _ _ fact1030 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp72)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic25 _ _ _ fact1013 fact1031 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp72)))
private theorem fact1033 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic66 _ _ _ fact1024 fact1032 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp72)))
private theorem fact1034 : CompactSpace (sp72) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1035 : Countable (sp72) :=
  propLogic16 _ _ fact183 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1036 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic32 _ _ _ fact174 fact1029 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1037 : ¬(LocallyConnectedSpace (sp72)) :=
  propLogic18 _ _ fact1036 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1038 : ¬(∃ o : LinearOrder (sp72), @OrderTopology (sp72) _ o.toPreorder) := by
  have h2144 : (∃ o : LinearOrder (sp72), @OrderTopology (sp72) _ o.toPreorder) → (PreconnectedSpace (sp72)) → (LocallyConnectedSpace (sp72)) := by
    clear * -
    let X : Type _ := sp72
    intro h1 h2
    let : PreconnectedSpace (sp72) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp72))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp72))
  have h2139 : ¬(∃ o : LinearOrder (sp72), @OrderTopology (sp72) _ o.toPreorder) := propLogic66 (PreconnectedSpace (sp72)) (∃ o : LinearOrder (sp72), @OrderTopology (sp72) _ o.toPreorder) (LocallyConnectedSpace (sp72)) fact1013 fact1037 h2144
  exact h2139
private theorem fact1039 : ¬(T2Space (sp72)) :=
  propLogic88 _ _ _ _ fact1034 fact1035 fact1038 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp72)))
private theorem fact1040 : TopologyByExample.DSpace (sp72) :=
  propLogic16 _ _ fact158 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1041 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic16 _ _ fact986 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1042 : TopologyByExample.SoberSpace (sp72) :=
  propLogic16 _ _ fact170 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1043 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic18 _ _ fact990 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1044 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic18 _ _ fact992 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1045 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic18 _ _ fact995 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1046 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic18 _ _ fact994 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1047 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic16 _ _ fact166 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1048 : LocallyCompactSpace (sp72) :=
  propLogic16 _ _ fact171 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1049 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic16 _ _ fact177 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1050 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic18 _ _ fact179 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1051 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic10 _ _ Shared02.fact522 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact1052 : ¬(Finite (sp72)) :=
  propLogic18 _ _ fact1051 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1053 : FirstCountableTopology (sp72) :=
  propLogic16 _ _ fact485 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1054 : SecondCountableTopology (sp72) :=
  propLogic16 _ _ fact488 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1055 : BaireSpace (sp72) :=
  propLogic16 _ _ fact1009 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1056 : T0Space (sp72) :=
  propLogic16 _ _ fact188 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1057 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact540 fact153 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1058 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact531 fact152 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1059 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic124 _ _ _ _ _ _ _ _ _ _ Shared03.fact641 Shared02.fact534 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1060 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact642 fact1059 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1061 : T2Space (OnePoint (ℕ)) :=
  propLogic147 _ _ _ Shared03.fact641 fact173 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1062 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact641 fact1061 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1063 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact532 fact158 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1064 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact541 fact986 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1065 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact538 fact170 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1066 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic44 _ _ _ fact990 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic44 _ _ _ fact992 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1068 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic44 _ _ _ fact995 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1069 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic44 _ _ _ fact994 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1070 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact646 fact166 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1071 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic41 _ _ _ Shared02.fact523 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1072 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact645 fact171 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1073 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact526 fact175 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1074 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact521 fact177 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic41 _ _ _ Shared02.fact535 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1076 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact512 fact174 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1077 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic41 _ _ _ Shared02.fact522 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1078 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact648 fact183 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1079 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact534 fact485 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1080 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact533 fact488 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1081 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared02.fact516 fact1009 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1082 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact651 fact188 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1083 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic53 _ _ _ Shared02.fact55 («conditional_rule.sum-t-d» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1084 : ¬(T1Space (sp28)) :=
  propLogic53 _ _ _ Shared01.fact1318 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic53 _ _ _ Shared01.fact1320 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1086 : ¬(T2Space (sp28)) :=
  propLogic53 _ _ _ Shared01.fact1322 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1087 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
private theorem fact1088 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1087 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1089 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1088 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1090 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ fact1089 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1091 : TopologyByExample.DSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ fact1090 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1092 : TopologyByExample.DSpace (sp28) :=
  propLogic87 _ _ _ fact1091 Shared03.fact1326 («conditional_rule.sum-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1093 : TopologyByExample.KCSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ fact1089 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1094 : TopologyByExample.WellFilteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1093 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1095 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic87 _ _ _ fact1094 Shared03.fact1325 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1096 : TopologyByExample.SoberSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ fact1089 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1097 : TopologyByExample.SoberSpace (sp28) :=
  propLogic87 _ _ _ fact1096 Shared03.fact1324 («conditional_rule.sum-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1098 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic53 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1099 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1087 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1100 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1087 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1101 : AlexandrovDiscrete TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic33 _ _ _ fact1099 fact1100 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1102 : TopologyByExample.BSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1101 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1103 : TopologyByExample.CSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1102 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1104 : TopologyByExample.ScottTopologySpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic21 _ _ _ fact1103 fact1091 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1105 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic87 _ _ _ fact1104 Shared03.fact1329 («conditional_rule.sum-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic53 _ _ _ Shared02.fact9 («conditional_rule.sum-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic53 _ _ _ Shared02.fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1108 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic53 _ _ _ Shared02.fact0 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1109 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h2286 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h2286
  have h2287 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h2286
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h2287
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h2286
    let h_infinite := h2287
    exact (Infinite.not_finite))
private theorem fact1110 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ _ fact1087 fact1109 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1111 : ¬(CompactSpace (sp28)) :=
  propLogic50 _ _ _ fact1110 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1112 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic53 _ _ _ Shared02.fact1 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1113 : ¬(PrespectralSpace (sp28)) :=
  propLogic53 _ _ _ Shared02.fact22 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1114 : TopologyByExample.CoherentSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ fact1093 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1115 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic87 _ _ _ fact1114 Shared03.fact1311 («conditional_rule.sum-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1116 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic3 _ _ fact1110 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1117 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic50 _ _ _ fact1116 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1118 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic53 _ _ _ Shared01.fact1324 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1119 : ¬(Finite (sp28)) :=
  propLogic50 _ _ _ fact1109 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1120 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h2308 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h2308
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h2308
    exact (not_countable))
private theorem fact1121 : ¬(Countable (sp28)) :=
  propLogic50 _ _ _ fact1120 («conditional_rule.sum-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1122 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ fact1088 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1123 : FirstCountableTopology (sp28) :=
  propLogic87 _ _ _ fact1122 Shared02.fact47 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1124 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1087 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1125 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic31 _ _ _ fact1124 fact1120 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1126 : ¬(SecondCountableTopology (sp28)) :=
  propLogic50 _ _ _ fact1125 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1127 : ¬(BaireSpace (sp28)) :=
  propLogic53 _ _ _ Shared03.fact1663 («conditional_rule.sum-baire» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1128 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic6 _ _ fact1124 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1129 : T0Space (sp28) :=
  propLogic87 _ _ _ fact1128 Shared03.fact1322 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1130 : TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic9 _ _ Shared03.fact441 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1131 : TopologyByExample.DSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic9 _ _ Shared03.fact441 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1132 : ¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ Shared03.fact430 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1133 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic11 _ _ _ _ Shared03.fact439 Shared03.fact451 Shared03.fact456 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1134 : ¬(TopologyByExample.CSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ Shared03.fact434 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1135 : ¬(TopologyByExample.BSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact1134 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1136 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ Shared03.fact448 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1137 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact1833 («conditional_rule.sum-t-d» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1138 : ¬(T1Space (sp3)) :=
  propLogic50 _ _ _ Shared03.fact1837 («conditional_rule.sum-t1» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1139 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact584 («conditional_rule.sum-kc-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1140 : ¬(T2Space (sp3)) :=
  propLogic53 _ _ _ Shared02.fact594 («conditional_rule.sum-t2» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1141 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact1830 («conditional_rule.sum-d-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1142 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact596 («conditional_rule.sum-well-filtered» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1143 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact464 («conditional_rule.sum-sober» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1144 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic53 _ _ _ fact1132 («conditional_rule.sum-alexandrov» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1145 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic53 _ _ _ fact1133 («conditional_rule.sum-scott» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1146 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic53 _ _ _ fact1135 («conditional_rule.sum-b-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1147 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic53 _ _ _ fact1134 («conditional_rule.sum-c-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1148 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic87 _ _ _ Shared03.fact1824 Shared03.fact451 («conditional_rule.sum-core-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1149 : ¬(CompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact569 («conditional_rule.sum-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1150 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact434 («conditional_rule.sum-locally-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1151 : ¬(PrespectralSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact435 («conditional_rule.sum-compact-open-basis» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1152 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact448 («conditional_rule.sum-coherent» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1153 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic53 _ _ _ fact1136 («conditional_rule.sum-noetherian» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1154 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact601 («conditional_rule.sum-zero-dimensional» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1155 : ¬(Finite (sp3)) :=
  propLogic53 _ _ _ Shared03.fact457 («conditional_rule.sum-finite» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1156 : Countable (sp3) :=
  propLogic87 _ _ _ Shared03.fact1827 Shared03.fact439 («conditional_rule.sum-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1157 : ¬(FirstCountableTopology (sp3)) :=
  propLogic53 _ _ _ Shared03.fact430 («conditional_rule.sum-first-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1158 : ¬(SecondCountableTopology (sp3)) :=
  propLogic53 _ _ _ Shared03.fact456 («conditional_rule.sum-second-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1159 : ¬(BaireSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact444 («conditional_rule.sum-baire» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1160 : T0Space (sp3) :=
  propLogic87 _ _ _ Shared03.fact1836 Shared03.fact467 («conditional_rule.sum-t0» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1161 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic53 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1162 : ¬(T1Space (sp39)) :=
  propLogic53 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic50 _ _ _ Shared02.fact584 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : ¬(T2Space (sp39)) :=
  propLogic50 _ _ _ Shared02.fact594 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : TopologyByExample.DSpace (sp39) :=
  propLogic87 _ _ _ fact1131 Shared03.fact207 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic50 _ _ _ Shared02.fact596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic50 _ _ _ Shared03.fact464 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic50 _ _ _ fact1132 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1169 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic50 _ _ _ fact1133 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1170 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic50 _ _ _ fact1135 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic50 _ _ _ fact1134 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1172 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic87 _ _ _ Shared03.fact451 Shared03.fact198 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1173 : ¬(CompactSpace (sp39)) :=
  propLogic50 _ _ _ Shared02.fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic50 _ _ _ Shared03.fact434 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1175 : ¬(PrespectralSpace (sp39)) :=
  propLogic50 _ _ _ Shared03.fact435 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1176 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic50 _ _ _ Shared03.fact448 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1177 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic50 _ _ _ fact1136 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1178 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic50 _ _ _ Shared02.fact601 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1179 : ¬(Finite (sp39)) :=
  propLogic50 _ _ _ Shared03.fact457 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1180 : Countable (sp39) :=
  propLogic87 _ _ _ Shared03.fact439 Shared03.fact215 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1181 : ¬(FirstCountableTopology (sp39)) :=
  propLogic50 _ _ _ Shared03.fact430 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1182 : ¬(SecondCountableTopology (sp39)) :=
  propLogic50 _ _ _ Shared03.fact456 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1183 : ¬(BaireSpace (sp39)) :=
  propLogic50 _ _ _ Shared03.fact444 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1184 : T0Space (sp39) :=
  propLogic87 _ _ _ Shared03.fact467 Shared03.fact242 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1185 : TopologyByExample.TDSpace (sp40) :=
  propLogic87 _ _ _ fact1130 Shared03.fact90 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1186 : ¬(T1Space (sp40)) :=
  propLogic53 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic50 _ _ _ Shared02.fact584 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1188 : ¬(T2Space (sp40)) :=
  propLogic50 _ _ _ Shared02.fact594 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1189 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic53 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1190 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic50 _ _ _ Shared02.fact596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1191 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact464 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1192 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic50 _ _ _ fact1132 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1193 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic50 _ _ _ fact1133 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1194 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic50 _ _ _ fact1135 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1195 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic50 _ _ _ fact1134 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1196 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic87 _ _ _ Shared03.fact451 Shared03.fact51 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1197 : ¬(CompactSpace (sp40)) :=
  propLogic50 _ _ _ Shared02.fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1198 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact434 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1199 : ¬(PrespectralSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact435 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1200 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact448 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1201 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic50 _ _ _ fact1136 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1202 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic50 _ _ _ Shared02.fact601 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1203 : ¬(Finite (sp40)) :=
  propLogic50 _ _ _ Shared03.fact457 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1204 : Countable (sp40) :=
  propLogic87 _ _ _ Shared03.fact439 Shared03.fact80 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1205 : ¬(FirstCountableTopology (sp40)) :=
  propLogic50 _ _ _ Shared03.fact430 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1206 : ¬(SecondCountableTopology (sp40)) :=
  propLogic50 _ _ _ Shared03.fact456 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1207 : ¬(BaireSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact444 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1208 : T0Space (sp40) :=
  propLogic87 _ _ _ Shared03.fact467 Shared03.fact89 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1209 : TopologyByExample.TDSpace (sp41) :=
  propLogic87 _ _ _ fact1130 Shared03.fact1218 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1210 : ¬(T1Space (sp41)) :=
  propLogic53 _ _ _ Shared03.fact1220 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic50 _ _ _ Shared02.fact584 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1212 : ¬(T2Space (sp41)) :=
  propLogic50 _ _ _ Shared02.fact594 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1213 : TopologyByExample.DSpace (sp41) :=
  propLogic87 _ _ _ fact1131 Shared03.fact1215 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1214 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic50 _ _ _ Shared02.fact596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1215 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic50 _ _ _ Shared03.fact464 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1216 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic50 _ _ _ fact1132 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1217 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic50 _ _ _ fact1133 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1218 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic50 _ _ _ fact1135 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1219 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic50 _ _ _ fact1134 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1220 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic87 _ _ _ Shared03.fact451 Shared03.fact1209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1221 : ¬(CompactSpace (sp41)) :=
  propLogic50 _ _ _ Shared02.fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1222 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic50 _ _ _ Shared03.fact434 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1223 : ¬(PrespectralSpace (sp41)) :=
  propLogic50 _ _ _ Shared03.fact435 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1224 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic50 _ _ _ Shared03.fact448 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic50 _ _ _ fact1136 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic50 _ _ _ Shared02.fact601 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1227 : ¬(Finite (sp41)) :=
  propLogic50 _ _ _ Shared03.fact457 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1228 : Countable (sp41) :=
  propLogic87 _ _ _ Shared03.fact439 Shared03.fact1211 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1229 : ¬(FirstCountableTopology (sp41)) :=
  propLogic50 _ _ _ Shared03.fact430 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1230 : ¬(SecondCountableTopology (sp41)) :=
  propLogic50 _ _ _ Shared03.fact456 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1231 : ¬(BaireSpace (sp41)) :=
  propLogic50 _ _ _ Shared03.fact444 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1232 : T0Space (sp41) :=
  propLogic87 _ _ _ Shared03.fact467 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1233 : T1Space TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact1234 : TopologyByExample.TDSpace TopologyByExample.ColumnLimitGrid :=
  propLogic9 _ _ fact1233 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1235 : TopologyByExample.TDSpace (sp16) :=
  propLogic87 _ _ _ Shared02.fact1592 fact1234 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1236 : T1Space (sp16) :=
  propLogic87 _ _ _ Shared02.fact1573 fact1233 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic50 _ _ _ Shared00.fact28 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1238 : ¬(T2Space (sp16)) :=
  propLogic50 _ _ _ Shared00.fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1239 : TopologyByExample.DSpace TopologyByExample.ColumnLimitGrid :=
  propLogic9 _ _ fact1233 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1240 : TopologyByExample.DSpace (sp16) :=
  propLogic87 _ _ _ Shared02.fact1574 fact1239 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1241 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1242 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1589 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1243 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1538 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1244 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1585 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1245 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1543 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1246 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1542 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1247 : PrespectralSpace TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact1248 : LocallyCompactSpace TopologyByExample.ColumnLimitGrid :=
  propLogic6 _ _ fact1247 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1249 : TopologyByExample.CoreCompactSpace TopologyByExample.ColumnLimitGrid :=
  propLogic9 _ _ fact1248 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1250 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic87 _ _ _ Shared02.fact1565 fact1249 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1251 : ¬(CompactSpace TopologyByExample.ColumnLimitGrid) := TopologyByExample.ColumnLimitGrid.not_compactSpace
private theorem fact1252 : ¬(CompactSpace (sp16)) :=
  propLogic53 _ _ _ fact1251 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1253 : LocallyCompactSpace (sp16) :=
  propLogic87 _ _ _ Shared02.fact1581 fact1248 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1254 : PrespectralSpace (sp16) :=
  propLogic87 _ _ _ Shared00.fact20 fact1247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1255 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1554 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1256 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1583 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1257 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic50 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1258 : ¬(Finite (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1577 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1259 : Countable TopologyByExample.ColumnLimitGrid := inferInstance
private theorem fact1260 : Countable (sp16) :=
  propLogic87 _ _ _ Shared02.fact1540 fact1259 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1261 : ¬(FirstCountableTopology (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1537 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1262 : ¬(SecondCountableTopology (sp16)) :=
  propLogic50 _ _ _ Shared02.fact1541 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1263 : TopologyByExample.ScatteredSpace TopologyByExample.ColumnLimitGrid := TopologyByExample.ColumnLimitGrid.scatteredSpace
private theorem fact1264 : BaireSpace TopologyByExample.ColumnLimitGrid :=
  propLogic9 _ _ fact1263 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1265 : BaireSpace (sp16) :=
  propLogic87 _ _ _ Shared02.fact1546 fact1264 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1266 : T0Space TopologyByExample.ColumnLimitGrid :=
  propLogic9 _ _ fact1233 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1267 : T0Space (sp16) :=
  propLogic87 _ _ _ Shared02.fact1596 fact1266 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.ColumnLimitGrid)))
private theorem fact1268 : PrespectralSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic24 _ _ _ Shared03.fact192 Shared03.fact1025 («conditional_rule.countable-power-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact1269 : PrespectralSpace (sp62) :=
  propLogic2 _ _ fact1268 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (ℕ → CofiniteTopology ℕ)))
private theorem fact1270 : TopologyByExample.TDSpace (sp49) :=
  propLogic87 _ _ _ Shared00.fact130 Shared02.fact540 («conditional_rule.sum-t-d» (X := (sp62)) (Y := (ℕ)))
private theorem fact1271 : T1Space (sp49) :=
  propLogic87 _ _ _ Shared00.fact100 Shared02.fact531 («conditional_rule.sum-t1» (X := (sp62)) (Y := (ℕ)))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact126 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := (ℕ)))
private theorem fact1273 : ¬(T2Space (sp49)) :=
  propLogic50 _ _ _ Shared00.fact137 («conditional_rule.sum-t2» (X := (sp62)) (Y := (ℕ)))
private theorem fact1274 : TopologyByExample.DSpace (sp49) :=
  propLogic87 _ _ _ Shared00.fact101 Shared02.fact532 («conditional_rule.sum-d-space» (X := (sp62)) (Y := (ℕ)))
private theorem fact1275 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact139 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := (ℕ)))
private theorem fact1276 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact103 («conditional_rule.sum-sober» (X := (sp62)) (Y := (ℕ)))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic50 _ _ _ Shared00.fact98 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := (ℕ)))
private theorem fact1278 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact131 («conditional_rule.sum-scott» (X := (sp62)) (Y := (ℕ)))
private theorem fact1279 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact105 («conditional_rule.sum-b-space» (X := (sp62)) (Y := (ℕ)))
private theorem fact1280 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact104 («conditional_rule.sum-c-space» (X := (sp62)) (Y := (ℕ)))
private theorem fact1281 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic87 _ _ _ Shared00.fact112 Shared03.fact646 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := (ℕ)))
private theorem fact1282 : ¬(CompactSpace (sp49)) :=
  propLogic53 _ _ _ Shared02.fact523 («conditional_rule.sum-compact» (X := (sp62)) (Y := (ℕ)))
private theorem fact1283 : LocallyCompactSpace (sp49) :=
  propLogic87 _ _ _ Shared00.fact128 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := (ℕ)))
private theorem fact1284 : PrespectralSpace (sp49) :=
  propLogic87 _ _ _ fact1269 Shared02.fact526 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := (ℕ)))
private theorem fact1285 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact108 («conditional_rule.sum-coherent» (X := (sp62)) (Y := (ℕ)))
private theorem fact1286 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact129 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := (ℕ)))
private theorem fact1287 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic50 _ _ _ Shared00.fact141 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := (ℕ)))
private theorem fact1288 : ¬(Finite (sp49)) :=
  propLogic50 _ _ _ Shared00.fact121 («conditional_rule.sum-finite» (X := (sp62)) (Y := (ℕ)))
private theorem fact1289 : ¬(Countable (sp49)) :=
  propLogic50 _ _ _ Shared00.fact117 («conditional_rule.sum-countable» (X := (sp62)) (Y := (ℕ)))
private theorem fact1290 : FirstCountableTopology (sp49) :=
  propLogic87 _ _ _ Shared00.fact123 Shared02.fact534 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := (ℕ)))
private theorem fact1291 : ¬(SecondCountableTopology (sp49)) :=
  propLogic50 _ _ _ Shared00.fact133 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := (ℕ)))
private theorem fact1292 : BaireSpace (sp49) :=
  propLogic87 _ _ _ Shared00.fact106 Shared02.fact516 («conditional_rule.sum-baire» (X := (sp62)) (Y := (ℕ)))
private theorem fact1293 : T0Space (sp49) :=
  propLogic87 _ _ _ Shared00.fact135 Shared03.fact651 («conditional_rule.sum-t0» (X := (sp62)) (Y := (ℕ)))
private theorem fact1294 : TopologyByExample.TDSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact1247 Shared02.fact540 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1295 : T1Space (sp55) :=
  propLogic87 _ _ _ Shared03.fact1234 Shared02.fact531 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1297 : ¬(T2Space (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1254 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1298 : TopologyByExample.DSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact1235 Shared02.fact532 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1299 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1300 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1245 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1301 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic50 _ _ _ Shared00.fact50 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1302 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic50 _ _ _ Shared00.fact84 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1303 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic50 _ _ _ Shared00.fact58 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1304 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic50 _ _ _ Shared00.fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1305 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic87 _ _ _ Shared00.fact69 Shared03.fact646 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1306 : ¬(CompactSpace (sp55)) :=
  propLogic53 _ _ _ Shared02.fact523 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1307 : LocallyCompactSpace (sp55) :=
  propLogic87 _ _ _ Shared00.fact81 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1308 : PrespectralSpace (sp55) :=
  propLogic87 _ _ _ Shared00.fact66 Shared02.fact526 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1309 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1226 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1310 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic50 _ _ _ Shared00.fact82 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1311 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic50 _ _ _ Shared00.fact95 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1312 : ¬(Finite (sp55)) :=
  propLogic50 _ _ _ Shared00.fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1313 : Countable (sp55) :=
  propLogic87 _ _ _ Shared00.fact71 Shared03.fact648 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1314 : FirstCountableTopology (sp55) :=
  propLogic87 _ _ _ Shared03.fact1239 Shared02.fact534 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1315 : SecondCountableTopology (sp55) :=
  propLogic87 _ _ _ Shared00.fact85 Shared02.fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1316 : BaireSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact1221 Shared02.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1317 : T0Space (sp55) :=
  propLogic87 _ _ _ Shared03.fact1250 Shared03.fact651 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℕ)))
private theorem fact1318 : TopologyByExample.TDSpace (sp15) :=
  propLogic87 _ _ _ Shared00.fact130 Shared00.fact592 («conditional_rule.sum-t-d» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1319 : T1Space (sp15) :=
  propLogic87 _ _ _ Shared00.fact100 Shared00.fact586 («conditional_rule.sum-t1» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact126 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1321 : ¬(T2Space (sp15)) :=
  propLogic50 _ _ _ Shared00.fact137 («conditional_rule.sum-t2» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1322 : TopologyByExample.DSpace (sp15) :=
  propLogic87 _ _ _ Shared00.fact101 Shared00.fact587 («conditional_rule.sum-d-space» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact139 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1324 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact103 («conditional_rule.sum-sober» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic50 _ _ _ Shared00.fact98 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact131 («conditional_rule.sum-scott» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact105 («conditional_rule.sum-b-space» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact104 («conditional_rule.sum-c-space» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1329 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic53 _ _ _ Shared00.fact582 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1330 : CompactSpace (sp15) :=
  propLogic87 _ _ _ Shared00.fact110 Shared00.fact574 («conditional_rule.sum-compact» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1331 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic53 _ _ _ Shared00.fact590 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1332 : ¬(PrespectralSpace (sp15)) :=
  propLogic53 _ _ _ Shared00.fact577 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1333 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact108 («conditional_rule.sum-coherent» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1334 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact129 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic50 _ _ _ Shared00.fact141 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1336 : ¬(Finite (sp15)) :=
  propLogic50 _ _ _ Shared00.fact121 («conditional_rule.sum-finite» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1337 : ¬(Countable (sp15)) :=
  propLogic50 _ _ _ Shared00.fact117 («conditional_rule.sum-countable» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1338 : FirstCountableTopology (sp15) :=
  propLogic87 _ _ _ Shared00.fact123 Shared00.fact589 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1339 : ¬(SecondCountableTopology (sp15)) :=
  propLogic50 _ _ _ Shared00.fact133 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1340 : BaireSpace (sp15) :=
  propLogic87 _ _ _ Shared00.fact106 Shared00.fact573 («conditional_rule.sum-baire» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1341 : T0Space (sp15) :=
  propLogic87 _ _ _ Shared00.fact135 Shared00.fact594 («conditional_rule.sum-t0» (X := (sp62)) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1342 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic21 _ _ _ Shared03.fact724 Shared03.fact725 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1343 : ¬(LocallyPathConnectedSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic20 _ _ _ fact1342 Shared02.fact496 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1344 : ¬(LocallyPathConnectedSpace (sp42)) :=
  propLogic12 _ _ fact1343 («conditional_rule.alexandroff-duplicate-locally-path-connected» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1345 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic1 _ _ fact1344 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp42)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic18 _ _ fact1345 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact1347 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic59 _ _ _ _ Shared02.fact545 Shared02.fact548 Shared02.fact549 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (sp42)))
private theorem fact1348 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic18 _ _ fact1347 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact1349 : ¬(PrespectralSpace (sp42)) :=
  propLogic10 _ _ Shared02.fact486 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1350 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic1 _ _ fact1349 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp42)))
private theorem fact1351 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact1350 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact1352 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic1 _ _ Shared02.fact549 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp42)))
private theorem fact1353 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic18 _ _ fact1352 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact1354 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ fact1349 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact1355 : ¬(CompactSpace (sp42)) :=
  propLogic10 _ _ Shared02.fact491 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1356 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic3 _ _ fact1355 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp42)))
private theorem fact1357 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact1356 («conditional_rule.open-extension-noetherian» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1358 : Nonempty (sp42) := by
  have h2773 : Nonempty (sp42) := TopologyByExample.AlexandroffDuplicate.nonempty
  exact h2773
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2774 : Nonempty (sp42) := condition1358
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1360 : ¬(Finite (sp42)) :=
  propLogic10 _ _ Shared02.fact492 («conditional_rule.alexandroff-duplicate-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1361 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact1360 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact1362 : Countable (sp20) :=
  propLogic16 _ _ Shared02.fact545 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact1363 : TopologyByExample.TDSpace (sp22) :=
  propLogic87 _ _ _ Shared02.fact552 Shared01.fact567 («conditional_rule.sum-t-d» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1364 : TopologyByExample.TDSpace (sp12) :=
  propLogic16 _ _ fact1363 («conditional_rule.open-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1365 : Nonempty (sp22) := by
  have h2788 : Nonempty (sp42) := condition1358
  let : Nonempty (sp42) := h2788
  have h2787 : Nonempty (sp22) := inferInstance
  exact h2787
private theorem fact1366 : ¬(T1Space (sp12)) :=
  have _h2789 : Nonempty (sp22) := condition1365
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact1367 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2792 : Nonempty (sp22) := condition1365
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact1368 : ¬(T2Space (sp12)) :=
  have _h2795 : Nonempty (sp22) := condition1365
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact1369 : TopologyByExample.DSpace (sp22) :=
  propLogic87 _ _ _ Shared02.fact547 Shared03.fact1377 («conditional_rule.sum-d-space» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1370 : TopologyByExample.DSpace (sp12) :=
  propLogic16 _ _ fact1369 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact1371 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic50 _ _ _ Shared02.fact555 («conditional_rule.sum-well-filtered» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ fact1371 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact1373 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic50 _ _ _ Shared02.fact551 («conditional_rule.sum-sober» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1374 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ fact1373 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact1375 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic50 _ _ _ fact1345 («conditional_rule.sum-alexandrov» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic18 _ _ fact1375 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic50 _ _ _ fact1347 («conditional_rule.sum-scott» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic18 _ _ fact1377 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic50 _ _ _ fact1350 («conditional_rule.sum-b-space» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1380 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic18 _ _ fact1379 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact1381 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic50 _ _ _ fact1352 («conditional_rule.sum-c-space» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1382 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic18 _ _ fact1381 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact1383 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic87 _ _ _ Shared02.fact544 Shared03.fact1352 («conditional_rule.sum-core-compact» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1384 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic16 _ _ fact1383 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact1385 : CompactSpace (sp12) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact1386 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic50 _ _ _ Shared02.fact549 («conditional_rule.sum-locally-compact» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1387 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic18 _ _ fact1386 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact1388 : ¬(PrespectralSpace (sp22)) :=
  propLogic50 _ _ _ fact1349 («conditional_rule.sum-compact-open-basis» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1389 : ¬(PrespectralSpace (sp12)) :=
  propLogic18 _ _ fact1388 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact1390 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic50 _ _ _ Shared02.fact543 («conditional_rule.sum-coherent» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1391 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic18 _ _ fact1390 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact1392 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic53 _ _ _ Shared03.fact1367 («conditional_rule.sum-noetherian» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1393 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic18 _ _ fact1392 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact1394 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2848 : Nonempty (sp22) := condition1365
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact1395 : ¬(Finite (sp22)) :=
  propLogic53 _ _ _ Shared03.fact1344 («conditional_rule.sum-finite» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1396 : ¬(Finite (sp12)) :=
  propLogic18 _ _ fact1395 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact1397 : ¬(Countable (sp22)) :=
  propLogic53 _ _ _ Shared03.fact1357 («conditional_rule.sum-countable» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1398 : ¬(Countable (sp12)) :=
  propLogic18 _ _ fact1397 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact1399 : FirstCountableTopology (sp22) :=
  propLogic87 _ _ _ Shared02.fact548 Shared03.fact1418 («conditional_rule.sum-first-countable» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1400 : FirstCountableTopology (sp12) :=
  propLogic16 _ _ fact1399 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact1401 : ¬(SecondCountableTopology (sp22)) :=
  propLogic53 _ _ _ Shared03.fact1382 («conditional_rule.sum-second-countable» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1402 : ¬(SecondCountableTopology (sp12)) :=
  propLogic18 _ _ fact1401 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact1403 : BaireSpace (sp22) :=
  propLogic87 _ _ _ Shared02.fact542 Shared03.fact1341 («conditional_rule.sum-baire» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1404 : BaireSpace (sp12) :=
  propLogic16 _ _ fact1403 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact1405 : T0Space (sp22) :=
  propLogic87 _ _ _ Shared02.fact553 Shared03.fact1388 («conditional_rule.sum-t0» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1406 : T0Space (sp12) :=
  propLogic16 _ _ fact1405 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact1407 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic10 _ _ Shared00.fact533 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1408 : ¬(T2Space (sp42)) :=
  propLogic10 _ _ Shared00.fact539 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1409 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic10 _ _ Shared00.fact541 («conditional_rule.alexandroff-duplicate-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1410 : T1Space (sp22) :=
  propLogic87 _ _ _ Shared02.fact546 Shared03.fact1376 («conditional_rule.sum-t1» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1411 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic50 _ _ _ fact1407 («conditional_rule.sum-kc-space» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1412 : ¬(T2Space (sp22)) :=
  propLogic50 _ _ _ fact1408 («conditional_rule.sum-t2» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1413 : ¬(CompactSpace (sp22)) :=
  propLogic53 _ _ _ Shared03.fact1345 («conditional_rule.sum-compact» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1414 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic50 _ _ _ fact1409 («conditional_rule.sum-zero-dimensional» (X := (sp42)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1415 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic50 _ _ _ Shared01.fact1753 («conditional_rule.sum-t-d» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1416 : ¬(T1Space (sp0)) :=
  propLogic50 _ _ _ Shared01.fact1755 («conditional_rule.sum-t1» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1417 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic53 _ _ _ fact1407 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1418 : ¬(T2Space (sp0)) :=
  propLogic53 _ _ _ fact1408 («conditional_rule.sum-t2» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1419 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic50 _ _ _ Shared01.fact1747 («conditional_rule.sum-d-space» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1420 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact555 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1421 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact551 («conditional_rule.sum-sober» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic53 _ _ _ fact1345 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1423 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic53 _ _ _ fact1347 («conditional_rule.sum-scott» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic53 _ _ _ fact1350 («conditional_rule.sum-b-space» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1425 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic53 _ _ _ fact1352 («conditional_rule.sum-c-space» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1426 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic87 _ _ _ Shared01.fact1744 Shared02.fact544 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1427 : ¬(CompactSpace (sp0)) :=
  propLogic53 _ _ _ fact1355 («conditional_rule.sum-compact» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1428 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact549 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1429 : ¬(PrespectralSpace (sp0)) :=
  propLogic53 _ _ _ fact1349 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1430 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact543 («conditional_rule.sum-coherent» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic53 _ _ _ fact1356 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1432 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic53 _ _ _ fact1409 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1433 : ¬(Finite (sp0)) :=
  propLogic53 _ _ _ fact1360 («conditional_rule.sum-finite» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1434 : Countable (sp0) :=
  propLogic87 _ _ _ Shared01.fact1745 Shared02.fact545 («conditional_rule.sum-countable» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1435 : FirstCountableTopology (sp0) :=
  propLogic87 _ _ _ Shared01.fact1749 Shared02.fact548 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1436 : SecondCountableTopology (sp0) :=
  propLogic87 _ _ _ Shared01.fact1751 Shared02.fact550 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1437 : BaireSpace (sp0) :=
  propLogic87 _ _ _ Shared01.fact1743 Shared02.fact542 («conditional_rule.sum-baire» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1438 : T0Space (sp0) :=
  propLogic87 _ _ _ Shared01.fact1754 Shared02.fact553 («conditional_rule.sum-t0» (X := (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp42)))
private theorem fact1439 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact240 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1440 : ¬(T1Space (sp1)) :=
  propLogic41 _ _ _ Shared03.fact246 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1441 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact222 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1442 : ¬(T2Space (sp1)) :=
  propLogic41 _ _ _ Shared03.fact247 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1443 : TopologyByExample.DSpace (sp1) :=
  propLogic55 _ _ _ Shared03.fact210 Shared02.fact547 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1444 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact250 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1445 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact236 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1446 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic41 _ _ _ Shared03.fact179 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1447 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact226 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1448 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact181 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1449 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact184 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1450 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic55 _ _ _ Shared03.fact201 Shared02.fact544 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1451 : ¬(CompactSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact188 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1452 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic44 _ _ _ Shared02.fact549 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1453 : ¬(PrespectralSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact190 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1454 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact186 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1455 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact224 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1456 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1457 : ¬(Finite (sp1)) :=
  propLogic41 _ _ _ Shared03.fact212 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1458 : ¬(Countable (sp1)) :=
  propLogic41 _ _ _ Shared03.fact203 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1459 : FirstCountableTopology (sp1) :=
  propLogic55 _ _ _ Shared03.fact220 Shared02.fact548 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1460 : SecondCountableTopology (sp1) :=
  propLogic55 _ _ _ Shared03.fact229 Shared02.fact550 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1461 : BaireSpace (sp1) :=
  propLogic55 _ _ _ Shared03.fact182 Shared02.fact542 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1462 : T0Space (sp1) :=
  propLogic55 _ _ _ Shared03.fact245 Shared02.fact553 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp42)))
private theorem fact1463 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic44 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1464 : ¬(T1Space (sp4)) :=
  propLogic44 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1465 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic44 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1466 : ¬(T2Space (sp4)) :=
  propLogic44 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1467 : TopologyByExample.DSpace (sp4) :=
  propLogic55 _ _ _ fact1370 Shared03.fact207 («conditional_rule.sum-d-space» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1468 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic41 _ _ _ fact1372 («conditional_rule.sum-well-filtered» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1469 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic41 _ _ _ fact1374 («conditional_rule.sum-sober» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1470 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic44 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1471 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic41 _ _ _ fact1378 («conditional_rule.sum-scott» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1472 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic41 _ _ _ fact1380 («conditional_rule.sum-b-space» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1473 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic41 _ _ _ fact1382 («conditional_rule.sum-c-space» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1474 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic55 _ _ _ fact1384 Shared03.fact198 («conditional_rule.sum-core-compact» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1475 : CompactSpace (sp4) :=
  propLogic55 _ _ _ fact1385 Shared03.fact1609 («conditional_rule.sum-compact» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1476 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic41 _ _ _ fact1387 («conditional_rule.sum-locally-compact» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1477 : ¬(PrespectralSpace (sp4)) :=
  propLogic41 _ _ _ fact1389 («conditional_rule.sum-compact-open-basis» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1478 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic41 _ _ _ fact1391 («conditional_rule.sum-coherent» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1479 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic41 _ _ _ fact1393 («conditional_rule.sum-noetherian» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1480 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic44 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1481 : ¬(Finite (sp4)) :=
  propLogic44 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1482 : ¬(Countable (sp4)) :=
  propLogic41 _ _ _ fact1398 («conditional_rule.sum-countable» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1483 : FirstCountableTopology (sp4) :=
  propLogic55 _ _ _ fact1400 Shared03.fact217 («conditional_rule.sum-first-countable» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1484 : ¬(SecondCountableTopology (sp4)) :=
  propLogic41 _ _ _ fact1402 («conditional_rule.sum-second-countable» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1485 : BaireSpace (sp4) :=
  propLogic55 _ _ _ fact1404 Shared02.fact714 («conditional_rule.sum-baire» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1486 : T0Space (sp4) :=
  propLogic55 _ _ _ fact1406 Shared03.fact242 («conditional_rule.sum-t0» (X := (sp12)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1487 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic44 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1488 : ¬(T1Space (sp10)) :=
  propLogic44 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1489 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic44 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1490 : ¬(T2Space (sp10)) :=
  propLogic44 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1491 : TopologyByExample.DSpace (sp10) :=
  propLogic55 _ _ _ Shared00.fact835 Shared03.fact207 («conditional_rule.sum-d-space» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1492 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic41 _ _ _ Shared00.fact854 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1493 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic41 _ _ _ Shared00.fact846 («conditional_rule.sum-sober» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1494 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic44 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1495 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic41 _ _ _ fact1348 («conditional_rule.sum-scott» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1496 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic41 _ _ _ fact1351 («conditional_rule.sum-b-space» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1497 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic41 _ _ _ fact1353 («conditional_rule.sum-c-space» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1498 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic55 _ _ _ Shared00.fact832 Shared03.fact198 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1499 : CompactSpace (sp10) :=
  propLogic55 _ _ _ Shared00.fact830 Shared03.fact1609 («conditional_rule.sum-compact» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1500 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic41 _ _ _ Shared00.fact841 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1501 : ¬(PrespectralSpace (sp10)) :=
  propLogic41 _ _ _ fact1354 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1502 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic41 _ _ _ Shared00.fact829 («conditional_rule.sum-coherent» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1503 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic41 _ _ _ fact1357 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1504 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic44 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1505 : ¬(Finite (sp10)) :=
  propLogic44 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1506 : Countable (sp10) :=
  propLogic55 _ _ _ fact1362 Shared03.fact215 («conditional_rule.sum-countable» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1507 : FirstCountableTopology (sp10) :=
  propLogic55 _ _ _ Shared00.fact837 Shared03.fact217 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1508 : SecondCountableTopology (sp10) :=
  propLogic55 _ _ _ Shared00.fact844 Shared03.fact216 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1509 : BaireSpace (sp10) :=
  propLogic55 _ _ _ Shared00.fact827 Shared02.fact714 («conditional_rule.sum-baire» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1510 : T0Space (sp10) :=
  propLogic55 _ _ _ Shared00.fact850 Shared03.fact242 («conditional_rule.sum-t0» (X := (sp20)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1511 : TopologyByExample.TDSpace (sp2) :=
  propLogic55 _ _ _ Shared03.fact92 Shared02.fact552 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1512 : ¬(T1Space (sp2)) :=
  propLogic41 _ _ _ Shared03.fact96 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1513 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact72 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1514 : ¬(T2Space (sp2)) :=
  propLogic41 _ _ _ Shared03.fact97 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1515 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact62 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1516 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact100 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1517 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact88 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1518 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic41 _ _ _ Shared03.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1519 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact78 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1520 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact30 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1521 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact36 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1522 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic55 _ _ _ Shared03.fact53 Shared02.fact544 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1523 : ¬(CompactSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1524 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared02.fact549 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1525 : ¬(PrespectralSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1526 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact39 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1527 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact75 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1528 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic41 _ _ _ Shared03.fact101 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1529 : ¬(Finite (sp2)) :=
  propLogic41 _ _ _ Shared03.fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1530 : ¬(Countable (sp2)) :=
  propLogic41 _ _ _ Shared03.fact59 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1531 : FirstCountableTopology (sp2) :=
  propLogic55 _ _ _ Shared03.fact70 Shared02.fact548 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1532 : SecondCountableTopology (sp2) :=
  propLogic55 _ _ _ Shared03.fact83 Shared02.fact550 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1533 : BaireSpace (sp2) :=
  propLogic55 _ _ _ Shared03.fact31 Shared02.fact542 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1534 : T0Space (sp2) :=
  propLogic55 _ _ _ Shared03.fact95 Shared02.fact553 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp42)))
private theorem fact1535 : TopologyByExample.TDSpace (sp9) :=
  propLogic55 _ _ _ Shared00.fact848 Shared02.fact748 («conditional_rule.sum-t-d» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1536 : ¬(T1Space (sp9)) :=
  propLogic44 _ _ _ Shared03.fact1390 («conditional_rule.sum-t1» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1537 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic44 _ _ _ Shared03.fact1364 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1538 : ¬(T2Space (sp9)) :=
  propLogic44 _ _ _ Shared03.fact1392 («conditional_rule.sum-t2» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1539 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic44 _ _ _ Shared03.fact1359 («conditional_rule.sum-d-space» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1540 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic44 _ _ _ Shared03.fact1385 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1541 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic44 _ _ _ Shared03.fact1386 («conditional_rule.sum-sober» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1542 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic41 _ _ _ fact1346 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1543 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic41 _ _ _ fact1348 («conditional_rule.sum-scott» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1544 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic41 _ _ _ fact1351 («conditional_rule.sum-b-space» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1545 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic41 _ _ _ fact1353 («conditional_rule.sum-c-space» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1546 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared00.fact832 Shared03.fact1355 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1547 : CompactSpace (sp9) :=
  propLogic55 _ _ _ Shared00.fact830 Shared02.fact731 («conditional_rule.sum-compact» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1548 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared00.fact841 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1549 : ¬(PrespectralSpace (sp9)) :=
  propLogic41 _ _ _ fact1354 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1550 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic41 _ _ _ Shared00.fact829 («conditional_rule.sum-coherent» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1551 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic41 _ _ _ fact1357 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1552 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic44 _ _ _ Shared03.fact1398 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1553 : ¬(Finite (sp9)) :=
  propLogic44 _ _ _ Shared03.fact1363 («conditional_rule.sum-finite» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1554 : Countable (sp9) :=
  propLogic55 _ _ _ fact1362 Shared03.fact1550 («conditional_rule.sum-countable» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1555 : FirstCountableTopology (sp9) :=
  propLogic55 _ _ _ Shared00.fact837 Shared03.fact1555 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : SecondCountableTopology (sp9) :=
  propLogic55 _ _ _ Shared00.fact844 Shared03.fact1565 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1557 : BaireSpace (sp9) :=
  propLogic55 _ _ _ Shared00.fact827 Shared03.fact1342 («conditional_rule.sum-baire» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : T0Space (sp9) :=
  propLogic55 _ _ _ Shared00.fact850 Shared03.fact1384 («conditional_rule.sum-t0» (X := (sp20)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : TopologyByExample.TDSpace (sp34) :=
  propLogic87 _ _ _ Shared02.fact552 Shared03.fact888 («conditional_rule.sum-t-d» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1560 : T1Space (sp34) :=
  propLogic87 _ _ _ Shared02.fact546 Shared03.fact891 («conditional_rule.sum-t1» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1561 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic50 _ _ _ fact1407 («conditional_rule.sum-kc-space» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1562 : ¬(T2Space (sp34)) :=
  propLogic50 _ _ _ fact1408 («conditional_rule.sum-t2» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1563 : TopologyByExample.DSpace (sp34) :=
  propLogic87 _ _ _ Shared02.fact547 Shared03.fact874 («conditional_rule.sum-d-space» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1564 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic50 _ _ _ Shared02.fact555 («conditional_rule.sum-well-filtered» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1565 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic50 _ _ _ Shared02.fact551 («conditional_rule.sum-sober» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1566 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic50 _ _ _ fact1345 («conditional_rule.sum-alexandrov» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1567 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic50 _ _ _ fact1347 («conditional_rule.sum-scott» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1568 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic50 _ _ _ fact1350 («conditional_rule.sum-b-space» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1569 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic50 _ _ _ fact1352 («conditional_rule.sum-c-space» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1570 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic87 _ _ _ Shared02.fact544 Shared03.fact869 («conditional_rule.sum-core-compact» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1571 : ¬(CompactSpace (sp34)) :=
  propLogic50 _ _ _ fact1355 («conditional_rule.sum-compact» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1572 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic50 _ _ _ Shared02.fact549 («conditional_rule.sum-locally-compact» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1573 : ¬(PrespectralSpace (sp34)) :=
  propLogic50 _ _ _ fact1349 («conditional_rule.sum-compact-open-basis» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1574 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic50 _ _ _ Shared02.fact543 («conditional_rule.sum-coherent» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1575 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic50 _ _ _ fact1356 («conditional_rule.sum-noetherian» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1576 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic50 _ _ _ fact1409 («conditional_rule.sum-zero-dimensional» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1577 : ¬(Finite (sp34)) :=
  propLogic50 _ _ _ fact1360 («conditional_rule.sum-finite» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1578 : ¬(Countable (sp34)) :=
  propLogic53 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1579 : FirstCountableTopology (sp34) :=
  propLogic87 _ _ _ Shared02.fact548 Shared03.fact879 («conditional_rule.sum-first-countable» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1580 : SecondCountableTopology (sp34) :=
  propLogic87 _ _ _ Shared02.fact550 Shared03.fact885 («conditional_rule.sum-second-countable» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1581 : BaireSpace (sp34) :=
  propLogic87 _ _ _ Shared02.fact542 Shared03.fact859 («conditional_rule.sum-baire» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1582 : T0Space (sp34) :=
  propLogic87 _ _ _ Shared02.fact553 Shared03.fact890 («conditional_rule.sum-t0» (X := (sp42)) (Y := (ℝ × ℝ)))
private theorem fact1583 : T1Space TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1584 : TopologyByExample.TDSpace TopologyByExample.ConvergentRows.Point :=
  propLogic9 _ _ fact1583 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1585 : SecondCountableTopology TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1586 : FirstCountableTopology TopologyByExample.ConvergentRows.Point :=
  propLogic9 _ _ fact1585 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1587 : PreirreducibleSpace TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1588 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ConvergentRows.Point) := TopologyByExample.TailCleanupMainClosures.convergentRows_not_biconnectedSpace
private theorem fact1589 : ¬(Subsingleton TopologyByExample.ConvergentRows.Point) :=
  propLogic3 _ _ fact1588 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1590 : ¬(T2Space TopologyByExample.ConvergentRows.Point) :=
  propLogic25 _ _ _ fact1587 fact1589 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1591 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic25 _ _ _ fact1586 fact1590 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1592 : ¬(TopologyByExample.KCSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic1 _ _ fact1591 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1593 : TopologyByExample.DSpace TopologyByExample.ConvergentRows.Point :=
  propLogic9 _ _ fact1583 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1594 : T0Space TopologyByExample.ConvergentRows.Point :=
  propLogic9 _ _ fact1583 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1595 : ¬(TopologyByExample.SoberSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic56 _ _ _ _ fact1587 fact1583 fact1589 (fun _ _ _ ↦ «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1596 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic148 _ _ _ _ fact1594 fact1586 fact1595 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1597 : ¬(LocallyCompactSpace TopologyByExample.ConvergentRows.Point) := TopologyByExample.ConvergentRows.not_locallyCompactSpace
private theorem fact1598 : ¬(AlexandrovDiscrete TopologyByExample.ConvergentRows.Point) :=
  propLogic1 _ _ fact1597 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1599 : Countable TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1600 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ConvergentRows.Point) :=
  propLogic59 _ _ _ _ fact1599 fact1586 fact1597 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1601 : ¬(TopologyByExample.CSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic1 _ _ fact1597 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1602 : ¬(TopologyByExample.BSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic1 _ _ fact1601 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1603 : TopologyByExample.CoherentSpace TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1604 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic149 _ _ _ _ _ fact1586 fact1603 fact1593 fact1597 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1605 : CompactSpace TopologyByExample.ConvergentRows.Point := inferInstance
private theorem fact1606 : ¬(PrespectralSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic1 _ _ fact1597 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1607 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic3 _ _ fact1606 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1608 : LocallyConnectedSpace TopologyByExample.ConvergentRows.Point :=
  propLogic6 _ _ fact1587 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1609 : ¬(ZeroDimensionalSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic7 _ _ _ fact1608 fact1598 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1610 : ¬(Finite TopologyByExample.ConvergentRows.Point) :=
  propLogic3 _ _ fact1598 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1611 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ConvergentRows.Point :=
  propLogic6 _ _ fact1599 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1612 : ¬(BaireSpace TopologyByExample.ConvergentRows.Point) :=
  propLogic61 _ _ _ _ _ fact1587 fact1611 fact1583 fact1589 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t1-implies-subsingleton» (X := (TopologyByExample.ConvergentRows.Point)))
private theorem fact1613 : T1Space (sp7) :=
  propLogic55 _ _ _ Shared02.fact1571 Shared02.fact1573 («conditional_rule.sum-t1» (X := (sp46)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1614 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic44 _ _ _ Shared00.fact28 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1615 : ¬(T2Space (sp7)) :=
  propLogic44 _ _ _ Shared00.fact38 («conditional_rule.sum-t2» (X := (sp46)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1616 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic44 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1617 : TopologyByExample.TDSpace (sp50) :=
  propLogic87 _ _ _ Shared02.fact469 fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1618 : T1Space (sp50) :=
  propLogic87 _ _ _ Shared02.fact458 fact240 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact464 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1620 : ¬(T2Space (sp50)) :=
  propLogic50 _ _ _ Shared02.fact472 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1621 : TopologyByExample.DSpace (sp50) :=
  propLogic87 _ _ _ Shared02.fact459 fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1622 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic87 _ _ _ Shared02.fact474 fact856 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1623 : TopologyByExample.SoberSpace (sp50) :=
  propLogic87 _ _ _ Shared02.fact468 fact858 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic50 _ _ _ Shared02.fact435 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact466 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact438 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact445 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1628 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact456 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1629 : CompactSpace (sp50) :=
  propLogic87 _ _ _ Shared02.fact453 fact263 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1630 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact434 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1631 : ¬(PrespectralSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1632 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact452 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact465 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact475 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1635 : ¬(Finite (sp50)) :=
  propLogic50 _ _ _ Shared02.fact462 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1636 : ¬(Countable (sp50)) :=
  propLogic53 _ _ _ fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1637 : FirstCountableTopology (sp50) :=
  propLogic87 _ _ _ Shared02.fact463 fact284 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1638 : ¬(SecondCountableTopology (sp50)) :=
  propLogic53 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1639 : ¬(BaireSpace (sp50)) :=
  propLogic50 _ _ _ Shared02.fact444 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1640 : T0Space (sp50) :=
  propLogic87 _ _ _ Shared02.fact471 fact288 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1641 : TopologyByExample.TDSpace (sp21) :=
  propLogic87 _ _ _ Shared01.fact408 fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1642 : T1Space (sp21) :=
  propLogic87 _ _ _ Shared01.fact399 fact240 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1643 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact403 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1644 : ¬(T2Space (sp21)) :=
  propLogic50 _ _ _ Shared01.fact410 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1645 : TopologyByExample.DSpace (sp21) :=
  propLogic87 _ _ _ Shared01.fact400 fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1646 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic87 _ _ _ Shared01.fact412 fact856 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1647 : TopologyByExample.SoberSpace (sp21) :=
  propLogic87 _ _ _ Shared01.fact407 fact858 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1648 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic50 _ _ _ Shared01.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1649 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact405 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1650 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1651 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1652 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact397 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1653 : CompactSpace (sp21) :=
  propLogic87 _ _ _ Shared01.fact396 fact263 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1654 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact389 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1655 : ¬(PrespectralSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact391 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1656 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact395 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1657 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact404 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1658 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic50 _ _ _ Shared01.fact413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1659 : ¬(Finite (sp21)) :=
  propLogic50 _ _ _ Shared01.fact401 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1660 : ¬(Countable (sp21)) :=
  propLogic53 _ _ _ fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1661 : FirstCountableTopology (sp21) :=
  propLogic87 _ _ _ Shared01.fact402 fact284 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1662 : ¬(SecondCountableTopology (sp21)) :=
  propLogic53 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1663 : BaireSpace (sp21) :=
  propLogic87 _ _ _ Shared01.fact393 fact876 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1664 : T0Space (sp21) :=
  propLogic87 _ _ _ Shared01.fact409 fact288 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1665 : TopologyByExample.TDSpace (sp47) :=
  propLogic87 _ _ _ fact1584 fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1666 : T1Space (sp47) :=
  propLogic87 _ _ _ fact1583 fact240 («conditional_rule.sum-t1» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1667 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic50 _ _ _ fact1592 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1668 : ¬(T2Space (sp47)) :=
  propLogic50 _ _ _ fact1590 («conditional_rule.sum-t2» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1669 : TopologyByExample.DSpace (sp47) :=
  propLogic87 _ _ _ fact1593 fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1670 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic50 _ _ _ fact1596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1671 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic50 _ _ _ fact1595 («conditional_rule.sum-sober» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1672 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic50 _ _ _ fact1598 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1673 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic50 _ _ _ fact1600 («conditional_rule.sum-scott» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1674 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic50 _ _ _ fact1602 («conditional_rule.sum-b-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1675 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic50 _ _ _ fact1601 («conditional_rule.sum-c-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1676 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic50 _ _ _ fact1604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1677 : CompactSpace (sp47) :=
  propLogic87 _ _ _ fact1605 fact263 («conditional_rule.sum-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1678 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic50 _ _ _ fact1597 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1679 : ¬(PrespectralSpace (sp47)) :=
  propLogic50 _ _ _ fact1606 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1680 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic87 _ _ _ fact1603 fact353 («conditional_rule.sum-coherent» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1681 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic50 _ _ _ fact1607 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1682 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic50 _ _ _ fact1609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1683 : ¬(Finite (sp47)) :=
  propLogic50 _ _ _ fact1610 («conditional_rule.sum-finite» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1684 : ¬(Countable (sp47)) :=
  propLogic53 _ _ _ fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1685 : FirstCountableTopology (sp47) :=
  propLogic87 _ _ _ fact1586 fact284 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1686 : ¬(SecondCountableTopology (sp47)) :=
  propLogic53 _ _ _ fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1687 : ¬(BaireSpace (sp47)) :=
  propLogic50 _ _ _ fact1612 («conditional_rule.sum-baire» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1688 : T0Space (sp47) :=
  propLogic87 _ _ _ fact1594 fact288 («conditional_rule.sum-t0» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact1689 : TopologyByExample.TDSpace (sp65) :=
  propLogic87 _ _ _ fact1584 Shared00.fact2015 («conditional_rule.sum-t-d» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1690 : T1Space (sp65) :=
  propLogic87 _ _ _ fact1583 Shared00.fact2009 («conditional_rule.sum-t1» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1691 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic50 _ _ _ fact1592 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1692 : ¬(T2Space (sp65)) :=
  propLogic50 _ _ _ fact1590 («conditional_rule.sum-t2» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1693 : TopologyByExample.DSpace (sp65) :=
  propLogic87 _ _ _ fact1593 Shared00.fact2010 («conditional_rule.sum-d-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1694 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic50 _ _ _ fact1596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1695 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic50 _ _ _ fact1595 («conditional_rule.sum-sober» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1696 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic50 _ _ _ fact1598 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1697 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic50 _ _ _ fact1600 («conditional_rule.sum-scott» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1698 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic50 _ _ _ fact1602 («conditional_rule.sum-b-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1699 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic50 _ _ _ fact1601 («conditional_rule.sum-c-space» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1700 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic50 _ _ _ fact1604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1701 : CompactSpace (sp65) :=
  propLogic87 _ _ _ fact1605 Shared00.fact2004 («conditional_rule.sum-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1702 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic50 _ _ _ fact1597 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1703 : ¬(PrespectralSpace (sp65)) :=
  propLogic50 _ _ _ fact1606 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1704 : TopologyByExample.CoherentSpace unitInterval :=
  propLogic9 _ _ Shared00.fact2013 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (unitInterval)))
private theorem fact1705 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic87 _ _ _ fact1603 fact1704 («conditional_rule.sum-coherent» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1706 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic50 _ _ _ fact1607 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1707 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic50 _ _ _ fact1609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1708 : ¬(Finite (sp65)) :=
  propLogic50 _ _ _ fact1610 («conditional_rule.sum-finite» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1709 : ¬(Countable (sp65)) :=
  propLogic53 _ _ _ Shared00.fact2006 («conditional_rule.sum-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1710 : FirstCountableTopology (sp65) :=
  propLogic87 _ _ _ fact1586 Shared00.fact2012 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1711 : SecondCountableTopology (sp65) :=
  propLogic87 _ _ _ fact1585 Shared00.fact2014 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1712 : ¬(BaireSpace (sp65)) :=
  propLogic50 _ _ _ fact1612 («conditional_rule.sum-baire» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1713 : T0Space (sp65) :=
  propLogic87 _ _ _ fact1594 Shared00.fact2016 («conditional_rule.sum-t0» (X := (TopologyByExample.ConvergentRows.Point)) (Y := (unitInterval)))
private theorem fact1714 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact533 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1715 : ¬(T1Space (sp14)) :=
  propLogic53 _ _ _ Shared01.fact526 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1716 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact528 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1717 : ¬(T2Space (sp14)) :=
  propLogic53 _ _ _ Shared01.fact534 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1718 : TopologyByExample.DSpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1758 Shared01.fact520 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1719 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1761 Shared01.fact506 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1720 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact507 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1721 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic53 _ _ _ Shared01.fact509 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1722 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1759 Shared01.fact531 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1723 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact512 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1724 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact511 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1725 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact518 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1726 : ¬(CompactSpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1755 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1727 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact510 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1728 : ¬(PrespectralSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact516 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1729 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1754 Shared01.fact514 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1730 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact530 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1731 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic53 _ _ _ Shared01.fact535 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1732 : ¬(Finite (sp14)) :=
  propLogic53 _ _ _ Shared01.fact521 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1733 : ¬(Countable (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1757 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1734 : ¬(FirstCountableTopology (sp14)) :=
  propLogic53 _ _ _ Shared01.fact508 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1735 : ¬(SecondCountableTopology (sp14)) :=
  propLogic53 _ _ _ Shared01.fact532 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1736 : ¬(BaireSpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1752 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1737 : T0Space (sp14) :=
  propLogic87 _ _ _ Shared02.fact1760 Shared01.fact505 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1738 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact533 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1739 : ¬(T1Space (sp5)) :=
  propLogic53 _ _ _ Shared01.fact526 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1740 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact528 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1741 : ¬(T2Space (sp5)) :=
  propLogic53 _ _ _ Shared01.fact534 («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1742 : TopologyByExample.DSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact1328 Shared01.fact520 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1743 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact1338 Shared01.fact506 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1744 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact507 («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1745 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic53 _ _ _ Shared01.fact509 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1746 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact1332 Shared01.fact531 («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1747 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact512 («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1748 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact511 («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1749 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact518 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1750 : ¬(CompactSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact1318 («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1751 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact510 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1752 : ¬(PrespectralSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact516 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1753 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact1315 Shared01.fact514 («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1754 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact530 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1755 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic53 _ _ _ Shared01.fact535 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1756 : ¬(Finite (sp5)) :=
  propLogic53 _ _ _ Shared01.fact521 («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1757 : ¬(Countable (sp5)) :=
  propLogic50 _ _ _ Shared03.fact1321 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1758 : ¬(FirstCountableTopology (sp5)) :=
  propLogic53 _ _ _ Shared01.fact508 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1759 : ¬(SecondCountableTopology (sp5)) :=
  propLogic53 _ _ _ Shared01.fact532 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1760 : BaireSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact1310 Shared01.fact513 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1761 : T0Space (sp5) :=
  propLogic87 _ _ _ Shared03.fact1335 Shared01.fact505 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1762 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact533 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1763 : ¬(T1Space (sp6)) :=
  propLogic53 _ _ _ Shared01.fact526 («conditional_rule.sum-t1» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1764 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact528 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1765 : ¬(T2Space (sp6)) :=
  propLogic53 _ _ _ Shared01.fact534 («conditional_rule.sum-t2» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1766 : TopologyByExample.DSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1674 Shared01.fact520 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1767 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1680 Shared01.fact506 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1768 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact507 («conditional_rule.sum-sober» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1769 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic53 _ _ _ Shared01.fact509 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1770 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1676 Shared01.fact531 («conditional_rule.sum-scott» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1771 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact512 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1772 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact511 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1773 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact518 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1774 : CompactSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1670 Shared01.fact515 («conditional_rule.sum-compact» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1775 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact510 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1776 : ¬(PrespectralSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact516 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1777 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1667 Shared01.fact514 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1778 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact530 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1779 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic53 _ _ _ Shared01.fact535 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1780 : ¬(Finite (sp6)) :=
  propLogic53 _ _ _ Shared01.fact521 («conditional_rule.sum-finite» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1781 : ¬(Countable (sp6)) :=
  propLogic50 _ _ _ Shared03.fact1672 («conditional_rule.sum-countable» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1782 : ¬(FirstCountableTopology (sp6)) :=
  propLogic53 _ _ _ Shared01.fact508 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1783 : ¬(SecondCountableTopology (sp6)) :=
  propLogic53 _ _ _ Shared01.fact532 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1784 : ¬(BaireSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact1665 («conditional_rule.sum-baire» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1785 : T0Space (sp6) :=
  propLogic87 _ _ _ Shared03.fact1678 Shared01.fact505 («conditional_rule.sum-t0» (X := ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1786 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1787 : ¬(T1Space (sp19)) :=
  propLogic50 _ _ _ Shared01.fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1788 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact528 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1789 : ¬(T2Space (sp19)) :=
  propLogic50 _ _ _ Shared01.fact534 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1790 : TopologyByExample.DSpace (sp19) :=
  propLogic87 _ _ _ Shared01.fact520 Shared03.fact1092 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1791 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic87 _ _ _ Shared01.fact506 Shared03.fact1119 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1792 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact507 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1793 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic50 _ _ _ Shared01.fact509 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1794 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic87 _ _ _ Shared01.fact531 Shared03.fact1100 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1795 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact512 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1796 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1797 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1798 : CompactSpace (sp19) :=
  propLogic87 _ _ _ Shared01.fact515 Shared03.fact1090 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1799 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact510 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1800 : ¬(PrespectralSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact516 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1801 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic87 _ _ _ Shared01.fact514 Shared03.fact1453 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1802 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact530 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1803 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic50 _ _ _ Shared01.fact535 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1804 : ¬(Finite (sp19)) :=
  propLogic50 _ _ _ Shared01.fact521 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1805 : ¬(Countable (sp19)) :=
  propLogic53 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1806 : ¬(FirstCountableTopology (sp19)) :=
  propLogic50 _ _ _ Shared01.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1807 : ¬(SecondCountableTopology (sp19)) :=
  propLogic50 _ _ _ Shared01.fact532 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1808 : BaireSpace (sp19) :=
  propLogic87 _ _ _ Shared01.fact513 Shared03.fact1083 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1809 : T0Space (sp19) :=
  propLogic87 _ _ _ Shared01.fact505 Shared03.fact1115 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
-- 10000000000111000000000: sum(telophase, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared03.fact390, Shared02.fact1903, fact0, fact1, Shared03.fact364, Shared03.fact399, Shared03.fact387, Shared03.fact328, Shared03.fact381, Shared03.fact337, Shared03.fact341, Shared03.fact356, Shared03.fact347, fact2, Shared03.fact349, Shared03.fact343, Shared03.fact376, fact3, Shared03.fact369, Shared03.fact361, Shared03.fact372, Shared03.fact384, fact4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (14337 : Nat).testBit i.val) :=
  Core.mk_realises 14337 (dec_true Shared03.fact390) (dec_false Shared02.fact1903) (dec_false fact0) (dec_false fact1) (dec_false Shared03.fact364) (dec_false Shared03.fact399) (dec_false Shared03.fact387) (dec_false Shared03.fact328) (dec_false Shared03.fact381) (dec_false Shared03.fact337) (dec_false Shared03.fact341) (dec_true Shared03.fact356) (dec_true Shared03.fact347) (dec_true fact2) (dec_false Shared03.fact349) (dec_false Shared03.fact343) (dec_false Shared03.fact376) (dec_false fact3) (dec_false Shared03.fact369) (dec_false Shared03.fact361) (dec_false Shared03.fact372) (dec_false Shared03.fact384) (dec_false fact4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact394, realises36⟩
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
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact389, Shared02.fact1902, Shared00.fact1107, Shared00.fact1120, Shared03.fact363, Shared03.fact398, Shared03.fact386, Shared03.fact327, Shared03.fact380, Shared03.fact336, Shared03.fact340, Shared03.fact355, Shared03.fact346, Shared00.fact1108, Shared00.fact1093, Shared00.fact1089, Shared00.fact1088, Shared00.fact1124, Shared03.fact368, Shared03.fact360, Shared03.fact371, Shared03.fact383, Shared00.fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true Shared03.fact389) (dec_false Shared02.fact1902) (dec_false Shared00.fact1107) (dec_false Shared00.fact1120) (dec_false Shared03.fact363) (dec_false Shared03.fact398) (dec_false Shared03.fact386) (dec_false Shared03.fact327) (dec_false Shared03.fact380) (dec_false Shared03.fact336) (dec_false Shared03.fact340) (dec_true Shared03.fact355) (dec_true Shared03.fact346) (dec_true Shared00.fact1108) (dec_true Shared00.fact1093) (dec_true Shared00.fact1089) (dec_true Shared00.fact1088) (dec_false Shared00.fact1124) (dec_false Shared03.fact368) (dec_false Shared03.fact360) (dec_false Shared03.fact371) (dec_false Shared03.fact383) (dec_false Shared00.fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact393, realises123⟩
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
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact242, fact243, fact244, fact245, fact247, fact248, fact249, fact255, fact257, fact260, fact261, fact268, fact269, fact270, fact274, fact275, fact279, fact280, fact281, fact283, fact285, fact286, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact255) (dec_false fact257) (dec_false fact260) (dec_false fact261) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact274) (dec_false fact275) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact283) (dec_true fact285) (dec_false fact286) (dec_false fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact289, realises257⟩
-- 00000000111101110000100: sum(nat-top-scott, sum(discrete-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness303 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact290, fact291, fact292, fact293, fact295, fact297, fact299, fact300, fact302, fact304, fact306, fact308, fact310, fact312, fact314, fact316, fact318, fact319, fact320, fact322, fact324, fact326, fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises303 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  Core.mk_realises 1109760 (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact295) (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_true fact302) (dec_true fact304) (dec_true fact306) (dec_true fact308) (dec_false fact310) (dec_true fact312) (dec_true fact314) (dec_true fact316) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact322) (dec_true fact324) (dec_false fact326) (dec_false fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact330, realises303⟩
-- 10000001111101110000100: sum(discrete-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness304 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact331, fact332, fact333, fact334, fact294, fact296, fact298, fact335, fact301, fact303, fact305, fact307, fact309, fact311, fact313, fact315, fact317, fact336, fact337, fact321, fact323, fact325, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises304 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  Core.mk_realises 1109889 (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact294) (dec_false fact296) (dec_false fact298) (dec_true fact335) (dec_true fact301) (dec_true fact303) (dec_true fact305) (dec_true fact307) (dec_false fact309) (dec_true fact311) (dec_true fact313) (dec_true fact315) (dec_false fact317) (dec_false fact336) (dec_false fact337) (dec_false fact321) (dec_true fact323) (dec_false fact325) (dec_false fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact329, realises304⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_true fact350) (dec_true fact351) (dec_true fact352) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact362, realises309⟩
-- 11001000000101100000110: sum(cofinite-naturals, product(discrete-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness359 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact364, fact366, fact367, fact368, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact378, fact382, fact384, fact386, fact388, fact390, fact391, fact392, fact394, fact396, fact398, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises359 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  Core.mk_realises 3172371 (dec_true fact364) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact378) (dec_false fact382) (dec_true fact384) (dec_true fact386) (dec_false fact388) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact394) (dec_true fact396) (dec_true fact398) (dec_false fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact401, realises359⟩
-- 11001000000101100001110: sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness438 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact403, fact405, fact406, fact407, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact417, fact419, fact421, fact423, fact425, fact427, fact428, fact429, fact431, fact433, fact435, fact436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises438 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  Core.mk_realises 3696659 (dec_true fact403) (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact417) (dec_false fact419) (dec_true fact421) (dec_true fact423) (dec_false fact425) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact431) (dec_true fact433) (dec_true fact435) (dec_false fact436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow438 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact438, realises438⟩
-- 11001000000101110001110: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness472 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises472 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  Core.mk_realises 3729427 (dec_true fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_false fact451) (dec_true fact452) (dec_true fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_true fact459) (dec_true fact460) (dec_false fact461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow472 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact462, realises472⟩
-- 11001000000111110001110: sum(cofinite-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness482 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) := ⟨fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact486, fact489, fact490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises482 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  Core.mk_realises 3733523 (dec_true fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476) (dec_true fact477) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_true fact486) (dec_true fact489) (dec_false fact490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow482 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact491, realises482⟩
-- 10001000000101000000001: closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness529 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared02.fact291, Shared02.fact299, Shared02.fact268, Shared02.fact300, Shared02.fact257, Shared02.fact303, Shared02.fact285, Shared02.fact202, Shared02.fact276, Shared02.fact211, Shared02.fact217, Shared02.fact243, Shared02.fact226, fact493, Shared02.fact229, Shared02.fact223, Shared02.fact272, Shared02.fact304, Shared02.fact261, Shared02.fact248, Shared02.fact265, Shared02.fact280, Shared02.fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises529 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  Core.mk_realises 4204561 (dec_true Shared02.fact291) (dec_false Shared02.fact299) (dec_false Shared02.fact268) (dec_false Shared02.fact300) (dec_true Shared02.fact257) (dec_false Shared02.fact303) (dec_false Shared02.fact285) (dec_false Shared02.fact202) (dec_false Shared02.fact276) (dec_false Shared02.fact211) (dec_false Shared02.fact217) (dec_true Shared02.fact243) (dec_false Shared02.fact226) (dec_true fact493) (dec_false Shared02.fact229) (dec_false Shared02.fact223) (dec_false Shared02.fact272) (dec_false Shared02.fact304) (dec_false Shared02.fact261) (dec_false Shared02.fact248) (dec_false Shared02.fact265) (dec_false Shared02.fact280) (dec_true Shared02.fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow529 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, Shared02.fact298, realises529⟩
-- 11001000000101000000001: sum(plane, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness530 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact290, fact494, fact495, fact496, Shared02.fact256, Shared02.fact302, Shared02.fact284, Shared02.fact201, Shared02.fact275, Shared02.fact210, Shared02.fact216, Shared02.fact242, Shared02.fact225, fact492, Shared02.fact228, Shared02.fact222, Shared02.fact271, fact497, Shared02.fact260, Shared02.fact247, Shared02.fact264, Shared02.fact279, fact498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises530 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  Core.mk_realises 4204563 (dec_true Shared02.fact290) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_true Shared02.fact256) (dec_false Shared02.fact302) (dec_false Shared02.fact284) (dec_false Shared02.fact201) (dec_false Shared02.fact275) (dec_false Shared02.fact210) (dec_false Shared02.fact216) (dec_true Shared02.fact242) (dec_false Shared02.fact225) (dec_true fact492) (dec_false Shared02.fact228) (dec_false Shared02.fact222) (dec_false Shared02.fact271) (dec_false fact497) (dec_false Shared02.fact260) (dec_false Shared02.fact247) (dec_false Shared02.fact264) (dec_false Shared02.fact279) (dec_true fact498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow530 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared02.fact297, realises530⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared03.fact391, Shared03.fact396, Shared03.fact375, Shared03.fact397, Shared03.fact365, Shared03.fact400, Shared03.fact388, Shared03.fact329, Shared03.fact382, Shared03.fact338, Shared03.fact342, Shared03.fact357, Shared03.fact348, fact499, Shared03.fact350, Shared03.fact344, Shared03.fact377, Shared03.fact401, Shared03.fact370, Shared03.fact362, Shared03.fact373, Shared03.fact385, Shared03.fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true Shared03.fact391) (dec_false Shared03.fact396) (dec_false Shared03.fact375) (dec_false Shared03.fact397) (dec_false Shared03.fact365) (dec_false Shared03.fact400) (dec_false Shared03.fact388) (dec_false Shared03.fact329) (dec_false Shared03.fact382) (dec_false Shared03.fact338) (dec_false Shared03.fact342) (dec_true Shared03.fact357) (dec_true Shared03.fact348) (dec_true fact499) (dec_false Shared03.fact350) (dec_false Shared03.fact344) (dec_false Shared03.fact377) (dec_false Shared03.fact401) (dec_false Shared03.fact370) (dec_false Shared03.fact362) (dec_false Shared03.fact373) (dec_false Shared03.fact385) (dec_true Shared03.fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared03.fact395, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared01.fact1809, Shared01.fact1811, fact500, fact501, Shared01.fact1808, fact502, fact503, fact504, fact505, fact506, fact507, Shared01.fact1806, Shared01.fact1805, fact508, fact509, fact510, fact511, fact512, fact513, Shared01.fact1807, fact514, fact515, Shared01.fact1804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false Shared01.fact1809) (dec_false Shared01.fact1811) (dec_false fact500) (dec_false fact501) (dec_true Shared01.fact1808) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true Shared01.fact1806) (dec_true Shared01.fact1805) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false Shared01.fact1807) (dec_false fact514) (dec_false fact515) (dec_true Shared01.fact1804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, Shared01.fact1810, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_true fact528) (dec_true fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact539, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared00.fact1151, Shared00.fact1154, Shared00.fact1147, Shared00.fact1155, Shared00.fact1145, Shared00.fact1156, Shared00.fact1149, fact541, fact542, fact543, fact544, Shared00.fact1142, Shared00.fact1137, Shared00.fact1148, Shared00.fact1140, Shared00.fact1135, fact545, Shared00.fact1157, fact546, Shared00.fact1143, Shared00.fact1146, fact547, Shared00.fact1133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true Shared00.fact1151) (dec_false Shared00.fact1154) (dec_false Shared00.fact1147) (dec_false Shared00.fact1155) (dec_true Shared00.fact1145) (dec_false Shared00.fact1156) (dec_false Shared00.fact1149) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true Shared00.fact1142) (dec_true Shared00.fact1137) (dec_true Shared00.fact1148) (dec_true Shared00.fact1140) (dec_false Shared00.fact1135) (dec_false fact545) (dec_false Shared00.fact1157) (dec_false fact546) (dec_false Shared00.fact1143) (dec_false Shared00.fact1146) (dec_false fact547) (dec_true Shared00.fact1133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared00.fact1152, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared03.fact1074, Shared03.fact1076, Shared03.fact1068, Shared03.fact1077, Shared03.fact1065, Shared03.fact1078, Shared03.fact1073, Shared03.fact1054, Shared03.fact1071, Shared03.fact1055, Shared03.fact1058, Shared03.fact1062, Shared03.fact1060, Shared03.fact1069, Shared03.fact1061, Shared03.fact1059, Shared03.fact1070, Shared03.fact1079, Shared03.fact1066, Shared03.fact1063, Shared03.fact1067, Shared03.fact1072, Shared03.fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true Shared03.fact1074) (dec_true Shared03.fact1076) (dec_false Shared03.fact1068) (dec_false Shared03.fact1077) (dec_true Shared03.fact1065) (dec_false Shared03.fact1078) (dec_false Shared03.fact1073) (dec_false Shared03.fact1054) (dec_false Shared03.fact1071) (dec_false Shared03.fact1055) (dec_false Shared03.fact1058) (dec_true Shared03.fact1062) (dec_true Shared03.fact1060) (dec_true Shared03.fact1069) (dec_true Shared03.fact1061) (dec_false Shared03.fact1059) (dec_false Shared03.fact1070) (dec_false Shared03.fact1079) (dec_false Shared03.fact1066) (dec_false Shared03.fact1063) (dec_false Shared03.fact1067) (dec_false Shared03.fact1072) (dec_true Shared03.fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact1075, realises569⟩
-- 10000000000101010000001: closed-extension(sum(plane, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness610 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact548, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises610 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  Core.mk_realises 4237313 (dec_true fact548) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_true fact564) (dec_false fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_true fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow610 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact574, realises610⟩
-- 00001000000101010000001: sum(plane, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness611 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises611 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  Core.mk_realises 4237328 (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow611 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact598, realises611⟩
-- 10001000000101010000001: sum(plane, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness612 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises612 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  Core.mk_realises 4237329 (dec_true fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_false fact611) (dec_true fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow612 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact622, realises612⟩
-- 11001000000101010000001: sum(plane, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness613 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) := ⟨fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises613 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  Core.mk_realises 4237331 (dec_true fact623) (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_true fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow613 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact646, realises613⟩
-- 10001000000111010000001: open-extension(sum(plane, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness625 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact647, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises625 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  Core.mk_realises 4241425 (dec_true fact647) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_true fact660) (dec_true fact661) (dec_false fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow625 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))), inferInstance, fact671, realises625⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact672, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact672) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_true fact687) (dec_true fact688) (dec_true fact689) (dec_true fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact698, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact722, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_true fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact746, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact747, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact747) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact772, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨Shared01.fact1093, Shared01.fact1096, Shared01.fact1088, Shared01.fact1097, Shared01.fact1085, Shared01.fact1098, Shared01.fact1092, Shared01.fact1074, Shared01.fact1090, Shared01.fact1075, Shared01.fact1077, Shared01.fact1083, Shared01.fact1081, Shared01.fact1089, Shared01.fact1082, Shared01.fact1079, Shared01.fact1078, Shared01.fact1099, Shared01.fact1086, Shared01.fact1084, Shared01.fact1087, Shared01.fact1091, Shared01.fact1076⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false Shared01.fact1093) (dec_false Shared01.fact1096) (dec_false Shared01.fact1088) (dec_false Shared01.fact1097) (dec_true Shared01.fact1085) (dec_false Shared01.fact1098) (dec_false Shared01.fact1092) (dec_false Shared01.fact1074) (dec_false Shared01.fact1090) (dec_false Shared01.fact1075) (dec_false Shared01.fact1077) (dec_true Shared01.fact1083) (dec_true Shared01.fact1081) (dec_true Shared01.fact1089) (dec_true Shared01.fact1082) (dec_true Shared01.fact1079) (dec_true Shared01.fact1078) (dec_false Shared01.fact1099) (dec_false Shared01.fact1086) (dec_false Shared01.fact1084) (dec_false Shared01.fact1087) (dec_false Shared01.fact1091) (dec_true Shared01.fact1076)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared01.fact1094, realises661⟩
-- 11111110000000010100001: cohen-modified-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness670 : (TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank) ∧ (T1Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank) ∧ (T2Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(CompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(PrespectralSpace TopologyByExample.CohenModifiedPlank)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(Finite TopologyByExample.CohenModifiedPlank)) ∧ (¬(Countable TopologyByExample.CohenModifiedPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (BaireSpace TopologyByExample.CohenModifiedPlank) := ⟨fact775, fact774, fact776, fact773, fact777, fact778, fact779, fact781, fact782, fact786, fact785, fact787, fact788, fact784, fact789, fact790, fact791, fact792, fact794, fact793, fact780, fact795, fact797⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises670 : Core.studyRow (TopologyByExample.CohenModifiedPlank) = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  Core.mk_realises 4358271 (dec_true fact775) (dec_true fact774) (dec_true fact776) (dec_true fact773) (dec_true fact777) (dec_true fact778) (dec_true fact779) (dec_false fact781) (dec_false fact782) (dec_false fact786) (dec_false fact785) (dec_false fact787) (dec_false fact788) (dec_false fact784) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_true fact792) (dec_false fact794) (dec_false fact793) (dec_false fact780) (dec_false fact795) (dec_true fact797)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow670 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CohenModifiedPlank), inferInstance, fact798, realises670⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact809, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_true fact809) (dec_true fact811) (dec_true fact812) (dec_false fact813) (dec_true fact814) (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_true fact823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact824, realises791⟩
-- 00001110111101100000101: sum(nat-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness792 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises792 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  Core.mk_realises 5271408 (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_true fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_false fact837) (dec_true fact838) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_true fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow792 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact848, realises792⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact849, Shared00.fact1679, Shared00.fact1672, Shared00.fact1681, Shared00.fact1667, Shared00.fact1682, Shared00.fact1677, fact850, Shared00.fact1675, fact808, fact810, Shared00.fact1665, Shared00.fact1662, Shared00.fact1673, Shared00.fact1664, Shared00.fact1661, Shared00.fact1674, Shared00.fact1687, Shared00.fact1669, Shared00.fact1666, Shared00.fact1670, Shared00.fact1676, Shared00.fact1660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact849) (dec_false Shared00.fact1679) (dec_false Shared00.fact1672) (dec_false Shared00.fact1681) (dec_false Shared00.fact1667) (dec_false Shared00.fact1682) (dec_false Shared00.fact1677) (dec_true fact850) (dec_true Shared00.fact1675) (dec_true fact808) (dec_true fact810) (dec_true Shared00.fact1665) (dec_false Shared00.fact1662) (dec_true Shared00.fact1673) (dec_true Shared00.fact1664) (dec_false Shared00.fact1661) (dec_false Shared00.fact1674) (dec_false Shared00.fact1687) (dec_false Shared00.fact1669) (dec_false Shared00.fact1666) (dec_true Shared00.fact1670) (dec_false Shared00.fact1676) (dec_true Shared00.fact1660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared00.fact1678, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨Shared00.fact1305, Shared00.fact1307, Shared00.fact1292, Shared00.fact1308, Shared00.fact1288, Shared00.fact1309, Shared00.fact1302, Shared00.fact1260, Shared03.fact1775, Shared00.fact1262, Shared00.fact1275, Shared00.fact1283, Shared00.fact1279, Shared00.fact1293, Shared00.fact1281, Shared03.fact1768, Shared00.fact1295, Shared00.fact1310, Shared00.fact1289, Shared00.fact1285, Shared03.fact1772, Shared03.fact1778, Shared00.fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true Shared00.fact1305) (dec_false Shared00.fact1307) (dec_false Shared00.fact1292) (dec_false Shared00.fact1308) (dec_true Shared00.fact1288) (dec_true Shared00.fact1309) (dec_true Shared00.fact1302) (dec_true Shared00.fact1260) (dec_true Shared03.fact1775) (dec_true Shared00.fact1262) (dec_true Shared00.fact1275) (dec_true Shared00.fact1283) (dec_false Shared00.fact1279) (dec_true Shared00.fact1293) (dec_true Shared00.fact1281) (dec_false Shared03.fact1768) (dec_false Shared00.fact1295) (dec_false Shared00.fact1310) (dec_false Shared00.fact1289) (dec_false Shared00.fact1285) (dec_true Shared03.fact1772) (dec_false Shared03.fact1778) (dec_true Shared00.fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared03.fact1782, realises794⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact851, fact852, fact853, fact854, fact855, fact857, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_true fact857) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact878, realises801⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact889, fact891, fact892, fact893, fact894, fact896, fact898, fact899, fact900, fact901, fact902, fact904, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_true fact889) (dec_true fact891) (dec_true fact892) (dec_false fact893) (dec_true fact894) (dec_true fact896) (dec_true fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact904) (dec_false fact905) (dec_true fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact907, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_true fact913) (dec_true fact914) (dec_false fact915) (dec_true fact916) (dec_true fact917) (dec_true fact918) (dec_true fact919) (dec_false fact920) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_false fact929) (dec_true fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact931, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact932, Shared03.fact1391, Shared03.fact1365, Shared03.fact1393, Shared03.fact1360, Shared03.fact1394, Shared03.fact1387, fact933, Shared03.fact1380, fact888, fact890, Shared03.fact1356, Shared03.fact1346, Shared03.fact1366, fact895, fact897, Shared03.fact1368, Shared03.fact1399, Shared03.fact1361, Shared03.fact1358, fact903, Shared03.fact1383, Shared03.fact1343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact932) (dec_false Shared03.fact1391) (dec_false Shared03.fact1365) (dec_false Shared03.fact1393) (dec_false Shared03.fact1360) (dec_false Shared03.fact1394) (dec_false Shared03.fact1387) (dec_true fact933) (dec_true Shared03.fact1380) (dec_true fact888) (dec_true fact890) (dec_true Shared03.fact1356) (dec_false Shared03.fact1346) (dec_true Shared03.fact1366) (dec_true fact895) (dec_true fact897) (dec_false Shared03.fact1368) (dec_false Shared03.fact1399) (dec_false Shared03.fact1361) (dec_false Shared03.fact1358) (dec_true fact903) (dec_false Shared03.fact1383) (dec_true Shared03.fact1343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared03.fact1389, realises861⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared01.fact567, Shared03.fact1376, Shared03.fact1794, Shared03.fact1375, Shared03.fact1377, Shared01.fact568, Shared01.fact565, Shared03.fact1371, Shared03.fact1378, Shared03.fact1372, Shared03.fact1373, Shared03.fact1352, Shared03.fact1345, Shared03.fact1351, Shared01.fact555, Shared03.fact1795, Shared03.fact1367, Shared03.fact1370, Shared03.fact1344, Shared03.fact1357, Shared03.fact1418, Shared03.fact1382, Shared03.fact1341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared01.fact567) (dec_true Shared03.fact1376) (dec_true Shared03.fact1794) (dec_true Shared03.fact1375) (dec_true Shared03.fact1377) (dec_true Shared01.fact568) (dec_true Shared01.fact565) (dec_true Shared03.fact1371) (dec_true Shared03.fact1378) (dec_true Shared03.fact1372) (dec_true Shared03.fact1373) (dec_true Shared03.fact1352) (dec_false Shared03.fact1345) (dec_true Shared03.fact1351) (dec_true Shared01.fact555) (dec_true Shared03.fact1795) (dec_false Shared03.fact1367) (dec_true Shared03.fact1370) (dec_false Shared03.fact1344) (dec_false Shared03.fact1357) (dec_true Shared03.fact1418) (dec_false Shared03.fact1382) (dec_true Shared03.fact1341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared03.fact1388, realises886⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact241, fact240, fact276, fact239, fact246, fact856, fact858, fact254, fact256, fact259, fact258, fact267, fact263, fact266, fact273, fact353, fact278, fact272, fact277, fact282, fact284, fact251, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact241) (dec_true fact240) (dec_true fact276) (dec_true fact239) (dec_true fact246) (dec_true fact856) (dec_true fact858) (dec_false fact254) (dec_false fact256) (dec_false fact259) (dec_false fact258) (dec_true fact267) (dec_true fact263) (dec_true fact266) (dec_true fact273) (dec_true fact353) (dec_false fact278) (dec_true fact272) (dec_false fact277) (dec_false fact282) (dec_true fact284) (dec_false fact251) (dec_true fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact288, realises887⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact363, fact365, fact934, fact935, fact369, fact936, fact937, fact938, fact939, fact940, fact941, fact377, fact381, fact383, fact385, fact387, fact389, fact942, fact943, fact393, fact395, fact397, fact944⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact363) (dec_true fact365) (dec_false fact934) (dec_false fact935) (dec_true fact369) (dec_true fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact377) (dec_false fact381) (dec_true fact383) (dec_true fact385) (dec_false fact387) (dec_false fact389) (dec_false fact942) (dec_false fact943) (dec_false fact393) (dec_true fact395) (dec_true fact397) (dec_true fact944)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact400, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact945, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact945) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_true fact959) (dec_true fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_true fact966) (dec_true fact967) (dec_true fact968)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact969, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact402, fact404, fact970, fact971, fact408, fact972, fact973, fact974, fact975, fact976, fact977, fact416, fact418, fact420, fact422, fact424, fact426, fact978, fact979, fact430, fact432, fact434, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact402) (dec_true fact404) (dec_false fact970) (dec_false fact971) (dec_true fact408) (dec_true fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact416) (dec_false fact418) (dec_true fact420) (dec_true fact422) (dec_false fact424) (dec_false fact426) (dec_false fact978) (dec_false fact979) (dec_true fact430) (dec_true fact432) (dec_true fact434) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact437, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact981, fact982, fact983, fact984, fact985, fact987, fact988, fact991, fact993, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1010⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_true fact987) (dec_true fact988) (dec_false fact991) (dec_false fact993) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_true fact1000) (dec_true fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_true fact1007) (dec_true fact1008) (dec_true fact1010)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1011, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1012, fact1023, fact1033, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1034, fact1048, fact1024, fact1049, fact1050, fact1032, fact1052, fact1035, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1012) (dec_false fact1023) (dec_false fact1033) (dec_false fact1039) (dec_true fact1040) (dec_true fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_true fact1047) (dec_true fact1034) (dec_true fact1048) (dec_true fact1024) (dec_true fact1049) (dec_false fact1050) (dec_false fact1032) (dec_false fact1052) (dec_true fact1035) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1056, realises1090⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1057, fact1058, fact1060, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1057) (dec_true fact1058) (dec_true fact1060) (dec_true fact1062) (dec_true fact1063) (dec_true fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_true fact1072) (dec_true fact1073) (dec_true fact1074) (dec_false fact1075) (dec_true fact1076) (dec_false fact1077) (dec_true fact1078) (dec_true fact1079) (dec_true fact1080) (dec_true fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1082, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared02.fact540, Shared02.fact531, Shared03.fact642, Shared03.fact641, Shared02.fact532, Shared02.fact541, Shared02.fact538, Shared02.fact513, Shared02.fact537, Shared02.fact514, Shared02.fact517, Shared03.fact646, Shared02.fact523, Shared03.fact645, Shared02.fact526, Shared02.fact521, Shared02.fact535, Shared02.fact512, Shared02.fact522, Shared03.fact648, Shared02.fact534, Shared02.fact533, Shared02.fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared02.fact540) (dec_true Shared02.fact531) (dec_true Shared03.fact642) (dec_true Shared03.fact641) (dec_true Shared02.fact532) (dec_true Shared02.fact541) (dec_true Shared02.fact538) (dec_true Shared02.fact513) (dec_true Shared02.fact537) (dec_true Shared02.fact514) (dec_true Shared02.fact517) (dec_true Shared03.fact646) (dec_false Shared02.fact523) (dec_true Shared03.fact645) (dec_true Shared02.fact526) (dec_true Shared02.fact521) (dec_false Shared02.fact535) (dec_true Shared02.fact512) (dec_false Shared02.fact522) (dec_true Shared03.fact648) (dec_true Shared02.fact534) (dec_true Shared02.fact533) (dec_true Shared02.fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact651, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact153, fact152, fact1059, fact1061, fact158, fact986, fact170, fact990, fact992, fact995, fact994, fact166, fact168, fact171, fact175, fact177, fact179, fact174, fact1051, fact183, fact485, fact488, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact153) (dec_true fact152) (dec_true fact1059) (dec_true fact1061) (dec_true fact158) (dec_true fact986) (dec_true fact170) (dec_false fact990) (dec_false fact992) (dec_false fact995) (dec_false fact994) (dec_true fact166) (dec_true fact168) (dec_true fact171) (dec_true fact175) (dec_true fact177) (dec_false fact179) (dec_true fact174) (dec_false fact1051) (dec_true fact183) (dec_true fact485) (dec_true fact488) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact188, realises1114⟩
-- 00001110100000010000100: sum(discrete-ordinal-limit-successors, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1140 : (¬(TopologyByExample.TDSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1083, fact1084, fact1085, fact1086, fact1092, fact1095, fact1097, fact1098, fact1105, fact1106, fact1107, fact1108, fact1111, fact1112, fact1113, fact1115, fact1117, fact1118, fact1119, fact1121, fact1123, fact1126, fact1127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1140 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  Core.mk_realises 1081712 (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1092) (dec_true fact1095) (dec_true fact1097) (dec_false fact1098) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1115) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1121) (dec_true fact1123) (dec_false fact1126) (dec_false fact1127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1129, realises1140⟩
-- 11001000000100000001000: countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1189 : (TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point) ∧ (T1Space TopologyByExample.CountableCoreExample.Point) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(T2Space TopologyByExample.CountableCoreExample.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.CountableCoreExample.Point) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CountableCoreExample.Point)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point) ∧ (¬(CompactSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(Finite TopologyByExample.CountableCoreExample.Point)) ∧ (Countable TopologyByExample.CountableCoreExample.Point) ∧ (¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point)) ∧ (¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point)) ∧ (¬(BaireSpace TopologyByExample.CountableCoreExample.Point)) := ⟨fact1130, Shared03.fact441, Shared02.fact584, Shared02.fact594, fact1131, Shared02.fact596, Shared03.fact464, fact1132, fact1133, fact1135, fact1134, Shared03.fact451, Shared02.fact569, Shared03.fact434, Shared03.fact435, Shared03.fact448, fact1136, Shared02.fact601, Shared03.fact457, Shared03.fact439, Shared03.fact430, Shared03.fact456, Shared03.fact444⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1189 : Core.studyRow (TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (526355 : Nat).testBit i.val) :=
  Core.mk_realises 526355 (dec_true fact1130) (dec_true Shared03.fact441) (dec_false Shared02.fact584) (dec_false Shared02.fact594) (dec_true fact1131) (dec_false Shared02.fact596) (dec_false Shared03.fact464) (dec_false fact1132) (dec_false fact1133) (dec_false fact1135) (dec_false fact1134) (dec_true Shared03.fact451) (dec_false Shared02.fact569) (dec_false Shared03.fact434) (dec_false Shared03.fact435) (dec_false Shared03.fact448) (dec_false fact1136) (dec_false Shared02.fact601) (dec_false Shared03.fact457) (dec_true Shared03.fact439) (dec_false Shared03.fact430) (dec_false Shared03.fact456) (dec_false Shared03.fact444)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526355 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableCoreExample.Point), inferInstance, Shared03.fact467, realises1189⟩
-- 00000000000100000001000: sum(sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros), countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1192 : (¬(TopologyByExample.TDSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) := ⟨fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1192 : Core.studyRow (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (526336 : Nat).testBit i.val) :=
  Core.mk_realises 526336 (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526336 : Nat).testBit i.val) :=
  ⟨(((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1160, realises1192⟩
-- 00001000000100000001000: sum(countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1195 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1195 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (526352 : Nat).testBit i.val) :=
  Core.mk_realises 526352 (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1184, realises1195⟩
-- 10000000000100000001000: sum(countable-branch-space, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1198 : (TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1198 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (526337 : Nat).testBit i.val) :=
  Core.mk_realises 526337 (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1208, realises1198⟩
-- 10001000000100000001000: sum(countable-branch-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1201 : (TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) := ⟨fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1201 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (526353 : Nat).testBit i.val) :=
  Core.mk_realises 526353 (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact1232, realises1201⟩
-- 11001000000101100001001: sum(alexandroff-duplicate(almost-disjoint-noetherian-nat), column-limit-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1229 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid))) := ⟨fact1235, fact1236, fact1237, fact1238, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1250, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1260, fact1261, fact1262, fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1229 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)) = (fun i ↦ (4745235 : Nat).testBit i.val) :=
  Core.mk_realises 4745235 (dec_true fact1235) (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1250) (dec_false fact1252) (dec_true fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.ColumnLimitGrid)), inferInstance, fact1267, realises1229⟩
-- 11001000000111100000101: alexandroff-duplicate(countable-power-cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1235 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (¬(Countable (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) := ⟨Shared00.fact130, Shared00.fact100, Shared00.fact126, Shared00.fact137, Shared00.fact101, Shared00.fact139, Shared00.fact103, Shared00.fact98, Shared00.fact131, Shared00.fact105, Shared00.fact104, Shared00.fact112, Shared00.fact110, Shared00.fact128, fact1269, Shared00.fact108, Shared00.fact129, Shared00.fact141, Shared00.fact121, Shared00.fact117, Shared00.fact123, Shared00.fact133, Shared00.fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1235 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) = (fun i ↦ (5273619 : Nat).testBit i.val) :=
  Core.mk_realises 5273619 (dec_true Shared00.fact130) (dec_true Shared00.fact100) (dec_false Shared00.fact126) (dec_false Shared00.fact137) (dec_true Shared00.fact101) (dec_false Shared00.fact139) (dec_false Shared00.fact103) (dec_false Shared00.fact98) (dec_false Shared00.fact131) (dec_false Shared00.fact105) (dec_false Shared00.fact104) (dec_true Shared00.fact112) (dec_true Shared00.fact110) (dec_true Shared00.fact128) (dec_true fact1269) (dec_false Shared00.fact108) (dec_false Shared00.fact129) (dec_false Shared00.fact141) (dec_false Shared00.fact121) (dec_false Shared00.fact117) (dec_true Shared00.fact123) (dec_false Shared00.fact133) (dec_true Shared00.fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273619 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)), inferInstance, Shared00.fact135, realises1235⟩
-- 11001000000101100000101: sum(alexandroff-duplicate(countable-power-cofinite-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1240 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ))) := ⟨fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1240 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)) = (fun i ↦ (5269523 : Nat).testBit i.val) :=
  Core.mk_realises 5269523 (dec_true fact1270) (dec_true fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_false fact1282) (dec_true fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1291) (dec_true fact1292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269523 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (ℕ)), inferInstance, fact1293, realises1240⟩
-- 11001000000101100001111: sum(alexandroff-duplicate(cofinite-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1246 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1246 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)) = (fun i ↦ (7890963 : Nat).testBit i.val) :=
  Core.mk_realises 7890963 (dec_true fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_true fact1307) (dec_true fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890963 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℕ)), inferInstance, fact1317, realises1246⟩
-- 11001000000010000000101: sum(alexandroff-duplicate(countable-power-cofinite-naturals), cofinite-point(metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1247 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) := ⟨fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1247 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) = (fun i ↦ (5246995 : Nat).testBit i.val) :=
  Core.mk_realises 5246995 (dec_true fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_false fact1339) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1247 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))), inferInstance, fact1341, realises1247⟩
-- 10001000000110000001111: open-extension(duplicate-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1267 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) := ⟨Shared00.fact848, Shared00.fact851, Shared00.fact839, Shared00.fact852, Shared00.fact835, Shared00.fact854, Shared00.fact846, fact1346, fact1348, fact1351, fact1353, Shared00.fact832, Shared00.fact830, Shared00.fact841, fact1354, Shared00.fact829, fact1357, fact1359, fact1361, fact1362, Shared00.fact837, Shared00.fact844, Shared00.fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1267 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7870481 : Nat).testBit i.val) :=
  Core.mk_realises 7870481 (dec_true Shared00.fact848) (dec_false Shared00.fact851) (dec_false Shared00.fact839) (dec_false Shared00.fact852) (dec_true Shared00.fact835) (dec_false Shared00.fact854) (dec_false Shared00.fact846) (dec_false fact1346) (dec_false fact1348) (dec_false fact1351) (dec_false fact1353) (dec_true Shared00.fact832) (dec_true Shared00.fact830) (dec_false Shared00.fact841) (dec_false fact1354) (dec_false Shared00.fact829) (dec_false fact1357) (dec_false fact1359) (dec_false fact1361) (dec_true fact1362) (dec_true Shared00.fact837) (dec_true Shared00.fact844) (dec_true Shared00.fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7870481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)), inferInstance, Shared00.fact850, realises1267⟩
-- 10001000000110000000101: open-extension(sum(duplicate-coded-cylinder-space, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1269 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) := ⟨fact1364, fact1366, fact1367, fact1368, fact1370, fact1372, fact1374, fact1376, fact1378, fact1380, fact1382, fact1384, fact1385, fact1387, fact1389, fact1391, fact1393, fact1394, fact1396, fact1398, fact1400, fact1402, fact1404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1269 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) = (fun i ↦ (5249041 : Nat).testBit i.val) :=
  Core.mk_realises 5249041 (dec_true fact1364) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1370) (dec_false fact1372) (dec_false fact1374) (dec_false fact1376) (dec_false fact1378) (dec_false fact1380) (dec_false fact1382) (dec_true fact1384) (dec_true fact1385) (dec_false fact1387) (dec_false fact1389) (dec_false fact1391) (dec_false fact1393) (dec_false fact1394) (dec_false fact1396) (dec_false fact1398) (dec_true fact1400) (dec_false fact1402) (dec_true fact1404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))), inferInstance, fact1406, realises1269⟩
-- 11001000000100000001111: duplicate-coded-cylinder-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1270 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) := ⟨Shared02.fact552, Shared02.fact546, fact1407, fact1408, Shared02.fact547, Shared02.fact555, Shared02.fact551, fact1345, fact1347, fact1350, fact1352, Shared02.fact544, fact1355, Shared02.fact549, fact1349, Shared02.fact543, fact1356, fact1409, fact1360, Shared02.fact545, Shared02.fact548, Shared02.fact550, Shared02.fact542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1270 : Core.studyRow (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) = (fun i ↦ (7866387 : Nat).testBit i.val) :=
  Core.mk_realises 7866387 (dec_true Shared02.fact552) (dec_true Shared02.fact546) (dec_false fact1407) (dec_false fact1408) (dec_true Shared02.fact547) (dec_false Shared02.fact555) (dec_false Shared02.fact551) (dec_false fact1345) (dec_false fact1347) (dec_false fact1350) (dec_false fact1352) (dec_true Shared02.fact544) (dec_false fact1355) (dec_false Shared02.fact549) (dec_false fact1349) (dec_false Shared02.fact543) (dec_false fact1356) (dec_false fact1409) (dec_false fact1360) (dec_true Shared02.fact545) (dec_true Shared02.fact548) (dec_true Shared02.fact550) (dec_true Shared02.fact542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point), inferInstance, Shared02.fact553, realises1270⟩
-- 11001000000100000000101: sum(duplicate-coded-cylinder-space, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1272 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1363, fact1410, fact1411, fact1412, fact1369, fact1371, fact1373, fact1375, fact1377, fact1379, fact1381, fact1383, fact1413, fact1386, fact1388, fact1390, fact1392, fact1414, fact1395, fact1397, fact1399, fact1401, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1272 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5244947 : Nat).testBit i.val) :=
  Core.mk_realises 5244947 (dec_true fact1363) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1369) (dec_false fact1371) (dec_false fact1373) (dec_false fact1375) (dec_false fact1377) (dec_false fact1379) (dec_false fact1381) (dec_true fact1383) (dec_false fact1413) (dec_false fact1386) (dec_false fact1388) (dec_false fact1390) (dec_false fact1392) (dec_false fact1414) (dec_false fact1395) (dec_false fact1397) (dec_true fact1399) (dec_false fact1401) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1405, realises1272⟩
-- 00000000000100000001111: sum(sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line), duplicate-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1274 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) := ⟨fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1274 : Core.studyRow ((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7866368 : Nat).testBit i.val) :=
  Core.mk_realises 7866368 (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_true fact1435) (dec_true fact1436) (dec_true fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866368 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1438, realises1274⟩
-- 00001000000100000000111: sum(closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott))), duplicate-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1280 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) := ⟨fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1280 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7342096 : Nat).testBit i.val) :=
  Core.mk_realises 7342096 (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1280 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1462, realises1280⟩
-- 00001000000110000000101: sum(open-extension(sum(duplicate-coded-cylinder-space, discrete-reals)), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1284 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5249040 : Nat).testBit i.val) :=
  Core.mk_realises 5249040 (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_true fact1485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1486, realises1284⟩
-- 00001000000110000001111: sum(open-extension(duplicate-coded-cylinder-space), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1288 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1288 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7870480 : Nat).testBit i.val) :=
  Core.mk_realises 7870480 (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_true fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1288 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7870480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1510, realises1288⟩
-- 10000000000100000000111: sum(closed-extension(product(line-two-origins, nat-upper-alexandrov)), duplicate-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1292 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) := ⟨fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1292 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7342081 : Nat).testBit i.val) :=
  Core.mk_realises 7342081 (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1534, realises1292⟩
-- 10000000000110000001111: sum(open-extension(duplicate-coded-cylinder-space), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1300 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1300 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7870465 : Nat).testBit i.val) :=
  Core.mk_realises 7870465 (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7870465 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1558, realises1300⟩
-- 11001000000100000000111: sum(duplicate-coded-cylinder-space, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1309 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) := ⟨fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1309 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)) = (fun i ↦ (7342099 : Nat).testBit i.val) :=
  Core.mk_realises 7342099 (dec_true fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342099 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)), inferInstance, fact1582, realises1309⟩
-- 11001000000010010001110: convergent-rows
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1319 : (TopologyByExample.TDSpace TopologyByExample.ConvergentRows.Point) ∧ (T1Space TopologyByExample.ConvergentRows.Point) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(T2Space TopologyByExample.ConvergentRows.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.ConvergentRows.Point) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(AlexandrovDiscrete TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ConvergentRows.Point)) ∧ (CompactSpace TopologyByExample.ConvergentRows.Point) ∧ (¬(LocallyCompactSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(PrespectralSpace TopologyByExample.ConvergentRows.Point)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ConvergentRows.Point) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConvergentRows.Point)) ∧ (¬(Finite TopologyByExample.ConvergentRows.Point)) ∧ (Countable TopologyByExample.ConvergentRows.Point) ∧ (FirstCountableTopology TopologyByExample.ConvergentRows.Point) ∧ (SecondCountableTopology TopologyByExample.ConvergentRows.Point) ∧ (¬(BaireSpace TopologyByExample.ConvergentRows.Point)) := ⟨fact1584, fact1583, fact1592, fact1590, fact1593, fact1596, fact1595, fact1598, fact1600, fact1602, fact1601, fact1604, fact1605, fact1597, fact1606, fact1603, fact1607, fact1609, fact1610, fact1599, fact1586, fact1585, fact1612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1319 : Core.studyRow (TopologyByExample.ConvergentRows.Point) = (fun i ↦ (3706899 : Nat).testBit i.val) :=
  Core.mk_realises 3706899 (dec_true fact1584) (dec_true fact1583) (dec_false fact1592) (dec_false fact1590) (dec_true fact1593) (dec_false fact1596) (dec_false fact1595) (dec_false fact1598) (dec_false fact1600) (dec_false fact1602) (dec_false fact1601) (dec_false fact1604) (dec_true fact1605) (dec_false fact1597) (dec_false fact1606) (dec_true fact1603) (dec_false fact1607) (dec_false fact1609) (dec_false fact1610) (dec_true fact1599) (dec_true fact1586) (dec_true fact1585) (dec_false fact1612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1319 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706899 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConvergentRows.Point), inferInstance, fact1594, realises1319⟩
-- 00001100100010010001001: countable-scott-lattice
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1320 : (¬(TopologyByExample.TDSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(T1Space TopologyByExample.CountableScottLattice.Space)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(T2Space TopologyByExample.CountableScottLattice.Space)) ∧ (TopologyByExample.DSpace TopologyByExample.CountableScottLattice.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CountableScottLattice.Space) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CountableScottLattice.Space)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.CountableScottLattice.Space) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CountableScottLattice.Space)) ∧ (CompactSpace TopologyByExample.CountableScottLattice.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(PrespectralSpace TopologyByExample.CountableScottLattice.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CountableScottLattice.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CountableScottLattice.Space)) ∧ (¬(Finite TopologyByExample.CountableScottLattice.Space)) ∧ (Countable TopologyByExample.CountableScottLattice.Space) ∧ (¬(FirstCountableTopology TopologyByExample.CountableScottLattice.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.CountableScottLattice.Space)) ∧ (BaireSpace TopologyByExample.CountableScottLattice.Space) := ⟨Shared01.fact533, Shared01.fact526, Shared01.fact528, Shared01.fact534, Shared01.fact520, Shared01.fact506, Shared01.fact507, Shared01.fact509, Shared01.fact531, Shared01.fact512, Shared01.fact511, Shared01.fact518, Shared01.fact515, Shared01.fact510, Shared01.fact516, Shared01.fact514, Shared01.fact530, Shared01.fact535, Shared01.fact521, Shared01.fact519, Shared01.fact508, Shared01.fact532, Shared01.fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1320 : Core.studyRow (TopologyByExample.CountableScottLattice.Space) = (fun i ↦ (4755760 : Nat).testBit i.val) :=
  Core.mk_realises 4755760 (dec_false Shared01.fact533) (dec_false Shared01.fact526) (dec_false Shared01.fact528) (dec_false Shared01.fact534) (dec_true Shared01.fact520) (dec_true Shared01.fact506) (dec_false Shared01.fact507) (dec_false Shared01.fact509) (dec_true Shared01.fact531) (dec_false Shared01.fact512) (dec_false Shared01.fact511) (dec_false Shared01.fact518) (dec_true Shared01.fact515) (dec_false Shared01.fact510) (dec_false Shared01.fact516) (dec_true Shared01.fact514) (dec_false Shared01.fact530) (dec_false Shared01.fact535) (dec_false Shared01.fact521) (dec_true Shared01.fact519) (dec_false Shared01.fact508) (dec_false Shared01.fact532) (dec_true Shared01.fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableScottLattice.Space), inferInstance, Shared01.fact505, realises1320⟩
-- 11001000000101000001111: duplicate-cofinite-left-ray-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1321 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) := ⟨Shared02.fact1591, Shared02.fact1571, Shared01.fact606, Shared01.fact616, Shared02.fact1572, Shared01.fact617, Shared01.fact590, Shared01.fact580, Shared01.fact610, Shared01.fact583, Shared01.fact591, Shared02.fact1564, Shared02.fact1557, Shared02.fact1580, Shared02.fact1560, Shared01.fact595, Shared01.fact608, Shared01.fact618, Shared01.fact601, Shared02.fact1568, Shared01.fact604, Shared01.fact611, Shared02.fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1321 : Core.studyRow (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) = (fun i ↦ (7874579 : Nat).testBit i.val) :=
  Core.mk_realises 7874579 (dec_true Shared02.fact1591) (dec_true Shared02.fact1571) (dec_false Shared01.fact606) (dec_false Shared01.fact616) (dec_true Shared02.fact1572) (dec_false Shared01.fact617) (dec_false Shared01.fact590) (dec_false Shared01.fact580) (dec_false Shared01.fact610) (dec_false Shared01.fact583) (dec_false Shared01.fact591) (dec_true Shared02.fact1564) (dec_false Shared02.fact1557) (dec_true Shared02.fact1580) (dec_false Shared02.fact1560) (dec_false Shared01.fact595) (dec_false Shared01.fact608) (dec_false Shared01.fact618) (dec_false Shared01.fact601) (dec_true Shared02.fact1568) (dec_true Shared01.fact604) (dec_true Shared01.fact611) (dec_true Shared02.fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874579 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat), inferInstance, Shared02.fact1595, realises1321⟩
-- 11001000000101000001001: sum(duplicate-cofinite-left-ray-rationals, alexandroff-duplicate(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1340 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared02.fact1593, fact1613, fact1614, fact1615, Shared02.fact1575, Shared02.fact1599, Shared02.fact1590, Shared02.fact1539, Shared02.fact1586, Shared02.fact1544, Shared02.fact1548, Shared02.fact1566, Shared02.fact1558, Shared02.fact1582, Shared02.fact1561, Shared02.fact1555, Shared02.fact1584, fact1616, Shared02.fact1578, Shared02.fact1569, Shared02.fact1579, Shared02.fact1587, Shared02.fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1340 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4728851 : Nat).testBit i.val) :=
  Core.mk_realises 4728851 (dec_true Shared02.fact1593) (dec_true fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true Shared02.fact1575) (dec_false Shared02.fact1599) (dec_false Shared02.fact1590) (dec_false Shared02.fact1539) (dec_false Shared02.fact1586) (dec_false Shared02.fact1544) (dec_false Shared02.fact1548) (dec_true Shared02.fact1566) (dec_false Shared02.fact1558) (dec_true Shared02.fact1582) (dec_false Shared02.fact1561) (dec_false Shared02.fact1555) (dec_false Shared02.fact1584) (dec_false fact1616) (dec_false Shared02.fact1578) (dec_true Shared02.fact1569) (dec_false Shared02.fact1579) (dec_false Shared02.fact1587) (dec_true Shared02.fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728851 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared02.fact1597, realises1340⟩
-- 11001110000010000000100: sum(cofinite-point(rationals), double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1363 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (T1Space ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1363 : Core.studyRow ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1052787 : Nat).testBit i.val) :=
  Core.mk_realises 1052787 (dec_true fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1363 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052787 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (ℚ)) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, fact1640, realises1363⟩
-- 11001110000010000000101: sum(cofinite-point(alexandroff-duplicate(rationals)), double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1366 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow))) := ⟨fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1366 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (5247091 : Nat).testBit i.val) :=
  Core.mk_realises 5247091 (dec_true fact1641) (dec_true fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_true fact1646) (dec_true fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_true fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_true fact1661) (dec_false fact1662) (dec_true fact1663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1366 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, fact1664, realises1366⟩
-- 11001000000010010000100: sum(convergent-rows, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1367 : (TopologyByExample.TDSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (T1Space ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(T2Space ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (CompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Finite ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FirstCountableTopology ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(BaireSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1367 : Core.studyRow ((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1085459 : Nat).testBit i.val) :=
  Core.mk_realises 1085459 (dec_true fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_true fact1677) (dec_false fact1678) (dec_false fact1679) (dec_true fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_true fact1685) (dec_false fact1686) (dec_false fact1687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1367 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085459 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConvergentRows.Point) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, fact1688, realises1367⟩
-- 11001000000010010000110: sum(convergent-rows, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1368 : (TopologyByExample.TDSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (T1Space ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(T2Space ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (CompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(Finite ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) ∧ (FirstCountableTopology ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (SecondCountableTopology ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval))) ∧ (¬(BaireSpace ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)))) := ⟨fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1368 : Core.studyRow ((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)) = (fun i ↦ (3182611 : Nat).testBit i.val) :=
  Core.mk_realises 3182611 (dec_true fact1689) (dec_true fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_true fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_true fact1710) (dec_true fact1711) (dec_false fact1712)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182611 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConvergentRows.Point) ⊕ (unitInterval)), inferInstance, fact1713, realises1368⟩
-- 00001100100000010000000: sum(sum(omega-one-succ-scott, smyth-powerdomain-rationals), countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1400 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) := ⟨fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1400 : Core.studyRow (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (33072 : Nat).testBit i.val) :=
  Core.mk_realises 33072 (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1718) (dec_true fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1400 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33072 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1737, realises1400⟩
-- 00001100100000010000001: sum(sum(closed-extension(smyth-powerdomain-rationals), omega-one-succ-scott), countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1401 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) := ⟨fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1401 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (4227376 : Nat).testBit i.val) :=
  Core.mk_realises 4227376 (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_true fact1742) (dec_true fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_true fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_true fact1760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1401 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227376 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1761, realises1401⟩
-- 00001100100010010000000: sum(sum(open-extension(smyth-powerdomain-rationals), omega-one-succ-scott), countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1404 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)))) := ⟨fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1404 : Core.studyRow (((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (37168 : Nat).testBit i.val) :=
  Core.mk_realises 37168 (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_true fact1766) (dec_true fact1767) (dec_false fact1768) (dec_false fact1769) (dec_true fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_true fact1774) (dec_false fact1775) (dec_false fact1776) (dec_true fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1404 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37168 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1785, realises1404⟩
-- 00001100100010010000001: sum(countable-scott-lattice, either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1405 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (CompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (BaireSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := ⟨fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1405 : Core.studyRow ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (4231472 : Nat).testBit i.val) :=
  Core.mk_realises 4231472 (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_true fact1790) (dec_true fact1791) (dec_false fact1792) (dec_false fact1793) (dec_true fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_true fact1798) (dec_false fact1799) (dec_false fact1800) (dec_true fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_true fact1808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1405 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1809, realises1405⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
