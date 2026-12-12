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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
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
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.IsolatedComposition
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MichaelLocal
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp1 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp3 := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp7 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp12 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp20 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)
private noncomputable abbrev sp27 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp32 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp33 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp35 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp36 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp37 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp42 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp43 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp46 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp47 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp50 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp52 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp54 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp55 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp56 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp60 := (TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)
private noncomputable abbrev sp63 := (TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp64 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp65 := (TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp66 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp67 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp68 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp69 := (TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp70 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp71 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp72 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp73 := TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace
private noncomputable abbrev sp74 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp75 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp76 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp77 := TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp78 := TopologyByExample.OpenExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp79 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp80 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp81 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1385 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1 : ¬(T1Space (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1388 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1381 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact3 : ¬(T2Space (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1389 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1379 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1390 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1383 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact7 : T2Space TopologyByExample.MisraE0 := inferInstance
private theorem fact8 : T1Space TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
private theorem fact10 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic9 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact11 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
private theorem fact12 : ¬(AlexandrovDiscrete TopologyByExample.MisraE0) :=
  propLogic4 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact13 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic68 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact14 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact15 : TopologyByExample.TDSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0) :=
  propLogic23 _ _ _ fact15 fact12 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact17 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic68 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact18 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
private theorem fact19 : T0Space TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact20 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
private theorem fact21 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogic12 _ _ _ fact19 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
private theorem fact23 : ¬(PrespectralSpace TopologyByExample.MisraE0) :=
  propLogic45 _ _ _ fact18 fact22 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact24 : ¬(TopologyByExample.BSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact25 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic68 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.CSpace TopologyByExample.MisraE0) :=
  propLogic23 _ _ _ fact15 fact12 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact27 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic68 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.SoberSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact29 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic45 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic11 _ _ _ fact7 fact29 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
private theorem fact31 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact32 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0) :=
  propLogic7 _ _ _ fact28 fact31 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact33 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic68 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact35 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact36 : ¬(CompactSpace (sp33)) :=
  propLogic68 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic68 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp33)) :=
  propLogic68 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1374 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0) :=
  propLogic9 _ _ fact35 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic68 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic68 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : Cardinal.mk TopologyByExample.MisraE0 = Cardinal.aleph 1 := TopologyByExample.MisraE0.cardinality
private theorem fact44 : ¬(Countable TopologyByExample.MisraE0) :=
  propLogic48 _ _ fact43 (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.MisraE0)) (h1 := h1))
private theorem fact45 : ¬(Finite TopologyByExample.MisraE0) :=
  propLogic9 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact46 : ¬(Finite (sp33)) :=
  propLogic68 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : ¬(Countable (sp33)) :=
  propLogic68 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact49 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic143 _ _ _ _ fact48 fact8 fact11 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact50 : ¬(FirstCountableTopology (sp33)) :=
  propLogic68 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact51 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraE0.not_countableChainCondition
private theorem fact52 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraE0) :=
  propLogic9 _ _ fact51 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraE0)))
private theorem fact53 : ¬(SecondCountableTopology TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraE0)))
private theorem fact54 : ¬(SecondCountableTopology (sp33)) :=
  propLogic68 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(BaireSpace (sp33)) :=
  propLogic69 _ _ _ Shared02.fact1373 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : T0Space (sp33) :=
  propLogic71 _ _ _ fact19 Shared02.fact1386 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : TopologyByExample.TDSpace (sp50) :=
  propLogic71 _ _ _ fact15 Shared02.fact1416 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(T1Space (sp50)) :=
  propLogic69 _ _ _ Shared02.fact1419 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact1409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(T2Space (sp50)) :=
  propLogic69 _ _ _ Shared02.fact1421 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact1403 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact1422 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact1415 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic68 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic68 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic68 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic68 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic68 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(CompactSpace (sp50)) :=
  propLogic68 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic68 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(PrespectralSpace (sp50)) :=
  propLogic68 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact1398 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic68 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic68 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact75 : ¬(Finite (sp50)) :=
  propLogic68 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : ¬(Countable (sp50)) :=
  propLogic68 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(FirstCountableTopology (sp50)) :=
  propLogic68 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(SecondCountableTopology (sp50)) :=
  propLogic68 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact79 : ¬(BaireSpace (sp50)) :=
  propLogic69 _ _ _ Shared02.fact1395 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : T0Space (sp50) :=
  propLogic71 _ _ _ fact19 Shared02.fact1417 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : TopologyByExample.TDSpace (sp46) :=
  propLogic24 _ _ _ fact15 Shared02.fact1852 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact82 : ¬(T1Space (sp46)) :=
  propLogic30 _ _ _ Shared02.fact1858 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact83 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic30 _ _ _ Shared01.fact1097 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact84 : ¬(T2Space (sp46)) :=
  propLogic30 _ _ _ Shared01.fact1113 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact85 : TopologyByExample.DSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact86 : TopologyByExample.DSpace (sp46) :=
  propLogic24 _ _ _ fact85 Shared02.fact1840 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic30 _ _ _ Shared01.fact1114 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact88 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic30 _ _ _ Shared01.fact1104 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact89 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact90 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic20 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic20 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic20 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact93 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic20 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact94 : ¬(CompactSpace (sp46)) :=
  propLogic20 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact95 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact96 : ¬(PrespectralSpace (sp46)) :=
  propLogic20 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact97 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic30 _ _ _ Shared01.fact1077 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact98 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic20 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic20 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact100 : ¬(Finite (sp46)) :=
  propLogic20 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact101 : ¬(Countable (sp46)) :=
  propLogic20 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact102 : ¬(FirstCountableTopology (sp46)) :=
  propLogic20 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact103 : ¬(SecondCountableTopology (sp46)) :=
  propLogic20 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact104 : ¬(BaireSpace (sp46)) :=
  propLogic30 _ _ _ Shared01.fact1075 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact105 : T0Space (sp46) :=
  propLogic24 _ _ _ fact19 Shared02.fact1856 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact106 : TopologyByExample.TDSpace (sp52) :=
  propLogic24 _ _ _ fact15 Shared03.fact1143 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact107 : T1Space (sp52) :=
  propLogic24 _ _ _ fact8 Shared03.fact1145 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1135 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact109 : ¬(T2Space (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1147 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact110 : TopologyByExample.DSpace (sp52) :=
  propLogic24 _ _ _ fact85 Shared03.fact1128 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact111 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1148 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1142 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact113 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic20 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic20 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact116 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic20 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic20 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact118 : ¬(CompactSpace (sp52)) :=
  propLogic20 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact119 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact120 : ¬(PrespectralSpace (sp52)) :=
  propLogic20 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1121 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic20 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic20 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact124 : ¬(Finite (sp52)) :=
  propLogic20 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : ¬(Countable (sp52)) :=
  propLogic20 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact126 : ¬(FirstCountableTopology (sp52)) :=
  propLogic20 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : ¬(SecondCountableTopology (sp52)) :=
  propLogic20 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact128 : ¬(BaireSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1119 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : T0Space (sp52) :=
  propLogic24 _ _ _ fact19 Shared03.fact1144 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact130 : T2Space TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
private theorem fact131 : T1Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact132 : TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact133 : TopologyByExample.TDSpace (sp54) :=
  propLogic13 _ _ _ fact132 Shared03.fact1042 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h254 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h256 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h256
private theorem fact136 : ¬(T1Space (sp54)) :=
  have _h255 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h257 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic31 _ _ _ Shared03.fact1222 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact137 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h260 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h261 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic120 _ _ _ Shared02.fact878 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact138 : ¬(T2Space (sp54)) :=
  have _h264 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h265 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic31 _ _ _ Shared02.fact886 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact139 : TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact140 : TopologyByExample.DSpace (sp54) :=
  propLogic13 _ _ _ fact139 Shared03.fact1214 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact141 : TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact142 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact143 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic13 _ _ _ fact142 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact144 : TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact145 : TopologyByExample.SoberSpace (sp54) :=
  propLogic13 _ _ _ fact144 Shared03.fact1012 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact146 : ¬(LocallyConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
private theorem fact147 : ¬(LocallyPathConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic9 _ _ fact146 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact148 : ¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact149 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h286 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h287 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact148 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact150 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic23 _ _ _ fact132 fact148 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact151 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h292 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h293 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic32 _ _ _ _ _ fact150 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact152 : ¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic23 _ _ _ fact132 fact148 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact153 : ¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact154 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h300 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h301 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact153 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact155 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h304 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h305 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact152 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact156 : TopologyByExample.PSpace TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
private theorem fact157 : ¬(DiscreteTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact158 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic167 _ _ _ _ fact156 fact131 fact157 (fun _ _ _ ↦ «conditional_rule.p-space-weakly-locally-compact-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact159 : ¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact160 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic7 _ _ _ fact144 fact159 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact161 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  have _h316 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h317 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact160 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact162 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countablyParacompactSpace
private theorem fact163 : ¬(CountablyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact164 : ¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact165 : ¬(CompactSpace (sp54)) :=
  have _h324 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h325 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact164 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact166 : ¬(LocallyCompactSpace (sp54)) :=
  have _h328 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h329 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic72 _ _ _ fact159 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact167 : ¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact168 : ¬(PrespectralSpace (sp54)) :=
  have _h334 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h335 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact167 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact169 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h338 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h339 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic66 _ _ _ _ _ Shared03.fact1019 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact170 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic9 _ _ fact164 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h344 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h345 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact170 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact172 : T0Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact173 : ¬(T25Space TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_t25Space
private theorem fact174 : ¬(TotallySeparatedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact175 : ¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic12 _ _ _ fact172 fact174 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact176 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h354 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h355 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact175 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact177 : ¬(∀ S : Set (Set TopologyByExample.MisraSparse.EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countableChainCondition
private theorem fact178 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic9 _ _ fact177 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact179 : ¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic60 _ _ _ fact130 fact178 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact180 : ¬(Finite (sp54)) :=
  have _h362 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h363 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact179 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact181 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic9 _ _ fact177 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact182 : ¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact183 : ¬(Countable (sp54)) :=
  have _h370 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h371 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact182 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact184 : ¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic143 _ _ _ _ fact156 fact131 fact157 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact185 : ¬(FirstCountableTopology (sp54)) :=
  have _h376 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic14 _ _ fact184 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact186 : ¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact187 : ¬(SecondCountableTopology (sp54)) :=
  have _h381 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic14 _ _ fact186 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact188 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.MisraSparse.EnumeratedLimit)) := not_not_intro TopologyByExample.MisraSparse.EnumeratedLimit.isMeagre_univ
private theorem fact189 : ¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  have _h385 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  propLogic2 _ _ fact188 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact190 : ¬(BaireSpace (sp54)) :=
  have _h387 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h388 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic65 _ _ _ _ _ _ _ fact189 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact191 : T0Space (sp54) :=
  propLogic13 _ _ _ fact172 Shared03.fact1011 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact192 : TopologyByExample.TDSpace (sp55) :=
  propLogic46 _ _ _ fact132 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact193 : T1Space (sp55) :=
  propLogic46 _ _ _ fact131 Shared03.fact333 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition194 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h398 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h398
private theorem fact195 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h397 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h399 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic88 _ _ _ Shared03.fact1134 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact196 : ¬(T2Space (sp55)) :=
  have _h402 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h403 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1146 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact197 : TopologyByExample.DSpace (sp55) :=
  propLogic46 _ _ _ fact139 Shared03.fact334 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact198 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic46 _ _ _ fact142 Shared02.fact1135 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact199 : TopologyByExample.SoberSpace (sp55) :=
  propLogic46 _ _ _ fact144 Shared02.fact1134 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact200 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h412 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h413 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1114 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact201 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h416 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h417 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic86 _ _ _ _ _ Shared03.fact1139 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact202 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h420 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h421 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1117 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact203 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h424 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h425 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1116 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact204 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h428 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h429 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic68 _ _ _ fact160 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact205 : ¬(CompactSpace (sp55)) :=
  have _h432 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h433 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic68 _ _ _ fact164 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact206 : ¬(LocallyCompactSpace (sp55)) :=
  have _h436 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h437 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic137 _ _ _ fact159 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact207 : ¬(PrespectralSpace (sp55)) :=
  have _h440 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h441 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic68 _ _ _ fact167 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact208 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h444 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h445 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic81 _ _ _ _ _ Shared03.fact298 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact209 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h448 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h449 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1137 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact210 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h452 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h453 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1112 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact211 : ¬(Finite (sp55)) :=
  have _h456 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h457 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1129 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact212 : ¬(Countable (sp55)) :=
  have _h460 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h461 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1126 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact213 : ¬(FirstCountableTopology (sp55)) :=
  have _h464 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic14 _ _ fact184 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact214 : ¬(SecondCountableTopology (sp55)) :=
  have _h467 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic14 _ _ fact186 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact215 : ¬(BaireSpace (sp55)) :=
  have _h470 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h471 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic121 _ _ _ _ _ _ _ fact189 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact216 : T0Space (sp55) :=
  propLogic46 _ _ _ fact172 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact217 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic22 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition218 : Nonempty TopologyByExample.MisraE0 := by
  have h479 : Nonempty TopologyByExample.MisraE0 := inferInstance
  exact h479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty (sp33) := by
  have h480 : Nonempty TopologyByExample.MisraE0 := condition218
  let : Nonempty TopologyByExample.MisraE0 := h480
  have h478 : Nonempty (sp33) := inferInstance
  exact h478
private theorem fact220 : ¬(T1Space (sp18)) :=
  have _h481 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact221 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h484 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact222 : ¬(T2Space (sp18)) :=
  have _h487 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact223 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic22 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact224 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic22 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact225 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic22 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact226 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic22 _ _ fact13 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact227 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic22 _ _ fact17 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact228 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic22 _ _ fact25 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact229 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic22 _ _ fact27 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact230 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic22 _ _ fact33 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact231 : CompactSpace (sp18) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact232 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic22 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact233 : ¬(PrespectralSpace (sp18)) :=
  propLogic22 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact234 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic22 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact235 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic22 _ _ fact41 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h516 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact237 : ¬(Finite (sp18)) :=
  propLogic22 _ _ fact46 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact238 : ¬(Countable (sp18)) :=
  propLogic22 _ _ fact47 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact239 : ¬(FirstCountableTopology (sp18)) :=
  propLogic22 _ _ fact50 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact240 : ¬(SecondCountableTopology (sp18)) :=
  propLogic22 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact241 : ¬(BaireSpace (sp18)) :=
  propLogic22 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact242 : T0Space (sp18) :=
  propLogic25 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact243 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic31 _ _ _ Shared03.fact1741 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact244 : ¬(T1Space (sp74)) :=
  propLogic31 _ _ _ Shared02.fact1387 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact245 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic31 _ _ _ Shared01.fact1331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact246 : ¬(T2Space (sp74)) :=
  propLogic31 _ _ _ Shared01.fact1338 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact247 : ¬(TopologyByExample.DSpace (sp74)) :=
  propLogic31 _ _ _ Shared03.fact895 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact248 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic31 _ _ _ Shared03.fact933 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact249 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic31 _ _ _ Shared03.fact923 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact250 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic29 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact251 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic29 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact252 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic29 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact253 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic29 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact254 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact255 : ¬(CompactSpace (sp74)) :=
  propLogic29 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact256 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic29 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact257 : ¬(PrespectralSpace (sp74)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact258 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact259 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic70 _ _ _ fact258 Shared03.fact936 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact260 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic29 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact261 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic29 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact262 : ¬(Finite (sp74)) :=
  propLogic29 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact263 : ¬(Countable (sp74)) :=
  propLogic29 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact264 : ¬(FirstCountableTopology (sp74)) :=
  propLogic29 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact265 : ¬(SecondCountableTopology (sp74)) :=
  propLogic29 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact266 : ¬(BaireSpace (sp74)) :=
  propLogic31 _ _ _ Shared03.fact922 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact267 : T0Space (sp74) :=
  propLogic70 _ _ _ fact19 Shared03.fact926 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact268 : TopologyByExample.TDSpace (sp75) :=
  propLogic70 _ _ _ fact15 Shared03.fact744 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact269 : ¬(T1Space (sp75)) :=
  propLogic31 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact270 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic31 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact271 : ¬(T2Space (sp75)) :=
  propLogic31 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact272 : ¬(TopologyByExample.DSpace (sp75)) :=
  propLogic31 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact273 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic31 _ _ _ Shared03.fact748 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact274 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic31 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact275 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic29 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact276 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic29 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact277 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic29 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact278 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic29 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact279 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact280 : ¬(CompactSpace (sp75)) :=
  propLogic29 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact281 : ¬(LocallyCompactSpace (sp75)) :=
  propLogic29 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact282 : ¬(PrespectralSpace (sp75)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact283 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic70 _ _ _ fact258 Shared03.fact729 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact284 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic29 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact285 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic29 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact286 : ¬(Finite (sp75)) :=
  propLogic29 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact287 : ¬(Countable (sp75)) :=
  propLogic29 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact288 : ¬(FirstCountableTopology (sp75)) :=
  propLogic29 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact289 : ¬(SecondCountableTopology (sp75)) :=
  propLogic29 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact290 : ¬(BaireSpace (sp75)) :=
  propLogic31 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact291 : T0Space (sp75) :=
  propLogic70 _ _ _ fact19 Shared03.fact743 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact292 : TopologyByExample.TDSpace (sp56) :=
  propLogic70 _ _ _ fact15 Shared03.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact293 : ¬(T1Space (sp56)) :=
  propLogic31 _ _ _ Shared03.fact799 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact294 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact791 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact295 : ¬(T2Space (sp56)) :=
  propLogic31 _ _ _ Shared03.fact800 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact296 : TopologyByExample.DSpace (sp56) :=
  propLogic70 _ _ _ fact85 Shared03.fact788 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact297 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact801 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact298 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact795 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact299 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic29 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact300 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic29 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact301 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic29 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact302 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic29 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact303 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact304 : ¬(CompactSpace (sp56)) :=
  propLogic29 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact305 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic29 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact306 : ¬(PrespectralSpace (sp56)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact307 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic70 _ _ _ fact258 Shared03.fact784 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact308 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic29 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact309 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic29 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact310 : ¬(Finite (sp56)) :=
  propLogic29 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact311 : ¬(Countable (sp56)) :=
  propLogic29 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact312 : ¬(FirstCountableTopology (sp56)) :=
  propLogic29 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact313 : ¬(SecondCountableTopology (sp56)) :=
  propLogic29 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact314 : ¬(BaireSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact781 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact315 : T0Space (sp56) :=
  propLogic70 _ _ _ fact19 Shared03.fact798 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact316 : TopologyByExample.TDSpace (sp80) :=
  propLogic71 _ _ _ fact15 Shared03.fact796 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact317 : T1Space (sp80) :=
  propLogic71 _ _ _ fact8 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact318 : ¬(TopologyByExample.KCSpace (sp80)) :=
  propLogic69 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact319 : ¬(T2Space (sp80)) :=
  propLogic69 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact320 : TopologyByExample.DSpace (sp80) :=
  propLogic71 _ _ _ fact85 Shared03.fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact321 : ¬(TopologyByExample.WellFilteredSpace (sp80)) :=
  propLogic69 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact322 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic69 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact323 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic69 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact324 : ¬(TopologyByExample.ScottTopologySpace (sp80)) :=
  propLogic69 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact325 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic69 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact326 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact327 : ¬(TopologyByExample.CoreCompactSpace (sp80)) :=
  propLogic68 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact328 : ¬(CompactSpace (sp80)) :=
  propLogic68 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact329 : ¬(LocallyCompactSpace (sp80)) :=
  propLogic68 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact330 : ¬(PrespectralSpace (sp80)) :=
  propLogic68 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact331 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic71 _ _ _ fact258 Shared03.fact783 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact332 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic68 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp80)) :=
  propLogic69 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact334 : ¬(Finite (sp80)) :=
  propLogic69 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact335 : ¬(Countable (sp80)) :=
  propLogic68 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact336 : ¬(FirstCountableTopology (sp80)) :=
  propLogic68 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact337 : ¬(SecondCountableTopology (sp80)) :=
  propLogic68 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact338 : ¬(BaireSpace (sp80)) :=
  propLogic69 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact339 : T0Space (sp80) :=
  propLogic71 _ _ _ fact19 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact340 : TopologyByExample.TDSpace (sp79) :=
  propLogic46 _ _ _ fact132 Shared03.fact1359 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition341 : Nonempty Prop := by
  have h728 : Nonempty Prop := inferInstance
  exact h728
private theorem fact342 : ¬(T1Space (sp79)) :=
  have _h727 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h729 : Nonempty Prop := condition341
  propLogic69 _ _ _ Shared03.fact1355 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact343 : ¬(TopologyByExample.KCSpace (sp79)) :=
  have _h732 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h733 : Nonempty Prop := condition341
  propLogic88 _ _ _ Shared03.fact1357 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact344 : ¬(T2Space (sp79)) :=
  have _h736 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h737 : Nonempty Prop := condition341
  propLogic69 _ _ _ Shared03.fact1360 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact345 : TopologyByExample.DSpace (sp79) :=
  propLogic46 _ _ _ fact139 Shared03.fact1352 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact346 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic46 _ _ _ fact142 Shared03.fact1351 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact347 : TopologyByExample.SoberSpace (sp79) :=
  propLogic46 _ _ _ fact144 Shared03.fact1350 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact348 : ¬(AlexandrovDiscrete (sp79)) :=
  have _h746 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h747 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact148 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact349 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  have _h750 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h751 : Nonempty Prop := condition341
  propLogic91 _ _ _ _ _ fact150 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact350 : ¬(TopologyByExample.BSpace (sp79)) :=
  have _h754 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h755 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact153 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact351 : ¬(TopologyByExample.CSpace (sp79)) :=
  have _h758 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h759 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact152 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact352 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  have _h762 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h763 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact160 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact353 : ¬(CompactSpace (sp79)) :=
  have _h766 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h767 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact164 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact354 : ¬(LocallyCompactSpace (sp79)) :=
  have _h770 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h771 : Nonempty Prop := condition341
  propLogic137 _ _ _ fact159 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact355 : ¬(PrespectralSpace (sp79)) :=
  have _h774 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h775 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact167 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact356 : TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact357 : TopologyByExample.CoherentSpace (sp79) :=
  have _h780 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h781 : Nonempty Prop := condition341
  propLogic157 _ _ _ _ _ fact356 Shared03.fact1342 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact358 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  have _h784 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h785 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact170 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact359 : ¬(ZeroDimensionalSpace (sp79)) :=
  have _h788 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h789 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact175 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact360 : ¬(Finite (sp79)) :=
  have _h792 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h793 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact179 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact361 : ¬(Countable (sp79)) :=
  have _h796 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h797 : Nonempty Prop := condition341
  propLogic68 _ _ _ fact182 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact362 : ¬(FirstCountableTopology (sp79)) :=
  have _h800 : Nonempty Prop := condition341
  propLogic14 _ _ fact184 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact363 : ¬(SecondCountableTopology (sp79)) :=
  have _h803 : Nonempty Prop := condition341
  propLogic14 _ _ fact186 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact364 : ¬(BaireSpace (sp79)) :=
  have _h806 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  have _h807 : Nonempty Prop := condition341
  propLogic121 _ _ _ _ _ _ _ fact189 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact365 : T0Space (sp79) :=
  propLogic46 _ _ _ fact172 Shared03.fact1349 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact366 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic22 _ _ fact243 («conditional_rule.open-extension-t-d» (X := (sp74)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition367 : Nonempty (sp74) := by
  have h815 : Nonempty TopologyByExample.MisraE0 := condition218
  let : Nonempty TopologyByExample.MisraE0 := h815
  have h814 : Nonempty (sp74) := inferInstance
  exact h814
private theorem fact368 : ¬(T1Space (sp49)) :=
  have _h816 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp74)))
private theorem fact369 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h819 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp74)))
private theorem fact370 : ¬(T2Space (sp49)) :=
  have _h822 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp74)))
private theorem fact371 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic22 _ _ fact247 («conditional_rule.open-extension-d-space» (X := (sp74)))
private theorem fact372 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic22 _ _ fact248 («conditional_rule.open-extension-well-filtered» (X := (sp74)))
private theorem fact373 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic22 _ _ fact249 («conditional_rule.open-extension-sober» (X := (sp74)))
private theorem fact374 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic22 _ _ fact250 («conditional_rule.open-extension-alexandrov» (X := (sp74)))
private theorem fact375 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic22 _ _ fact251 («conditional_rule.open-extension-scott» (X := (sp74)))
private theorem fact376 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic22 _ _ fact252 («conditional_rule.open-extension-b-space» (X := (sp74)))
private theorem fact377 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic22 _ _ fact253 («conditional_rule.open-extension-c-space» (X := (sp74)))
private theorem fact378 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic22 _ _ fact254 («conditional_rule.open-extension-core-compact» (X := (sp74)))
private theorem fact379 : CompactSpace (sp49) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp74)))
private theorem fact380 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic22 _ _ fact256 («conditional_rule.open-extension-locally-compact» (X := (sp74)))
private theorem fact381 : ¬(PrespectralSpace (sp49)) :=
  propLogic22 _ _ fact257 («conditional_rule.open-extension-compact-open-basis» (X := (sp74)))
private theorem fact382 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic25 _ _ fact259 («conditional_rule.open-extension-coherent» (X := (sp74)))
private theorem fact383 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic22 _ _ fact260 («conditional_rule.open-extension-noetherian» (X := (sp74)))
private theorem fact384 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h851 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp74)))
private theorem fact385 : ¬(Finite (sp49)) :=
  propLogic22 _ _ fact262 («conditional_rule.open-extension-finite» (X := (sp74)))
private theorem fact386 : ¬(Countable (sp49)) :=
  propLogic22 _ _ fact263 («conditional_rule.open-extension-countable» (X := (sp74)))
private theorem fact387 : ¬(FirstCountableTopology (sp49)) :=
  propLogic22 _ _ fact264 («conditional_rule.open-extension-first-countable» (X := (sp74)))
private theorem fact388 : ¬(SecondCountableTopology (sp49)) :=
  propLogic22 _ _ fact265 («conditional_rule.open-extension-second-countable» (X := (sp74)))
private theorem fact389 : ¬(BaireSpace (sp49)) :=
  propLogic22 _ _ fact266 («conditional_rule.open-extension-baire» (X := (sp74)))
private theorem fact390 : T0Space (sp49) :=
  propLogic25 _ _ fact267 («conditional_rule.open-extension-t0» (X := (sp74)))
private theorem fact391 : TopologyByExample.TDSpace (sp58) :=
  propLogic25 _ _ fact316 («conditional_rule.open-extension-t-d» (X := (sp80)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition392 : Nonempty (sp80) := by
  have h869 : Nonempty TopologyByExample.MisraE0 := condition218
  let : Nonempty TopologyByExample.MisraE0 := h869
  have h868 : Nonempty (sp80) := inferInstance
  exact h868
private theorem fact393 : ¬(T1Space (sp58)) :=
  have _h870 : Nonempty (sp80) := condition392
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp80)))
private theorem fact394 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h873 : Nonempty (sp80) := condition392
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp80)))
private theorem fact395 : ¬(T2Space (sp58)) :=
  have _h876 : Nonempty (sp80) := condition392
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp80)))
private theorem fact396 : TopologyByExample.DSpace (sp58) :=
  propLogic25 _ _ fact320 («conditional_rule.open-extension-d-space» (X := (sp80)))
private theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic22 _ _ fact321 («conditional_rule.open-extension-well-filtered» (X := (sp80)))
private theorem fact398 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic22 _ _ fact322 («conditional_rule.open-extension-sober» (X := (sp80)))
private theorem fact399 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic22 _ _ fact323 («conditional_rule.open-extension-alexandrov» (X := (sp80)))
private theorem fact400 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic22 _ _ fact324 («conditional_rule.open-extension-scott» (X := (sp80)))
private theorem fact401 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic22 _ _ fact325 («conditional_rule.open-extension-b-space» (X := (sp80)))
private theorem fact402 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic22 _ _ fact326 («conditional_rule.open-extension-c-space» (X := (sp80)))
private theorem fact403 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic22 _ _ fact327 («conditional_rule.open-extension-core-compact» (X := (sp80)))
private theorem fact404 : CompactSpace (sp58) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp80)))
private theorem fact405 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic22 _ _ fact329 («conditional_rule.open-extension-locally-compact» (X := (sp80)))
private theorem fact406 : ¬(PrespectralSpace (sp58)) :=
  propLogic22 _ _ fact330 («conditional_rule.open-extension-compact-open-basis» (X := (sp80)))
private theorem fact407 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic25 _ _ fact331 («conditional_rule.open-extension-coherent» (X := (sp80)))
private theorem fact408 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic22 _ _ fact332 («conditional_rule.open-extension-noetherian» (X := (sp80)))
private theorem fact409 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h905 : Nonempty (sp80) := condition392
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp80)))
private theorem fact410 : ¬(Finite (sp58)) :=
  propLogic22 _ _ fact334 («conditional_rule.open-extension-finite» (X := (sp80)))
private theorem fact411 : ¬(Countable (sp58)) :=
  propLogic22 _ _ fact335 («conditional_rule.open-extension-countable» (X := (sp80)))
private theorem fact412 : ¬(FirstCountableTopology (sp58)) :=
  propLogic22 _ _ fact336 («conditional_rule.open-extension-first-countable» (X := (sp80)))
private theorem fact413 : ¬(SecondCountableTopology (sp58)) :=
  propLogic22 _ _ fact337 («conditional_rule.open-extension-second-countable» (X := (sp80)))
private theorem fact414 : ¬(BaireSpace (sp58)) :=
  propLogic22 _ _ fact338 («conditional_rule.open-extension-baire» (X := (sp80)))
private theorem fact415 : T0Space (sp58) :=
  propLogic25 _ _ fact339 («conditional_rule.open-extension-t0» (X := (sp80)))
private theorem fact416 : TopologyByExample.TDSpace (sp62) :=
  propLogic25 _ _ fact132 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact417 : ¬(T1Space (sp62)) :=
  have _h922 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact418 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h925 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact419 : ¬(T2Space (sp62)) :=
  have _h928 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact420 : TopologyByExample.DSpace (sp62) :=
  propLogic25 _ _ fact139 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact421 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic25 _ _ fact142 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact422 : TopologyByExample.SoberSpace (sp62) :=
  propLogic25 _ _ fact144 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact423 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic22 _ _ fact148 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact424 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic22 _ _ fact150 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact425 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic22 _ _ fact153 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact426 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic22 _ _ fact152 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact427 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic22 _ _ fact160 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact428 : CompactSpace (sp62) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact429 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic22 _ _ fact159 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact430 : ¬(PrespectralSpace (sp62)) :=
  propLogic22 _ _ fact167 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact431 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic25 _ _ fact356 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact432 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic22 _ _ fact170 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact433 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h957 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition134
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact434 : ¬(Finite (sp62)) :=
  propLogic22 _ _ fact179 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact435 : ¬(Countable (sp62)) :=
  propLogic22 _ _ fact182 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact436 : ¬(FirstCountableTopology (sp62)) :=
  propLogic22 _ _ fact184 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact437 : ¬(SecondCountableTopology (sp62)) :=
  propLogic22 _ _ fact186 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact438 : ¬(BaireSpace (sp62)) :=
  propLogic22 _ _ fact189 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact439 : T0Space (sp62) :=
  propLogic25 _ _ fact172 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact440 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact256 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : ¬(T1Space (sp6)) :=
  propLogic69 _ _ _ Shared03.fact991 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact442 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact985 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact443 : ¬(T2Space (sp6)) :=
  propLogic69 _ _ _ Shared03.fact993 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact444 : TopologyByExample.DSpace (sp6) :=
  propLogic71 _ _ _ Shared00.fact1139 Shared03.fact980 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact994 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact446 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact989 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact447 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic69 _ _ _ Shared03.fact179 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact987 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact449 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact184 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact188 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic71 _ _ _ Shared03.fact1428 Shared03.fact214 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact452 : ¬(CompactSpace (sp6)) :=
  propLogic68 _ _ _ Shared03.fact1557 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact453 : LocallyCompactSpace (sp6) :=
  propLogic71 _ _ _ Shared03.fact1568 Shared03.fact238 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : PrespectralSpace (sp6) :=
  propLogic71 _ _ _ Shared03.fact1559 Shared03.fact978 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact455 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic68 _ _ _ Shared03.fact1555 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic68 _ _ _ Shared03.fact1570 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact997 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(Finite (sp6)) :=
  propLogic69 _ _ _ Shared03.fact982 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : Countable (sp6) :=
  propLogic71 _ _ _ Shared03.fact1436 Shared03.fact222 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : ¬(FirstCountableTopology (sp6)) :=
  propLogic69 _ _ _ Shared03.fact232 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : ¬(SecondCountableTopology (sp6)) :=
  propLogic69 _ _ _ Shared03.fact248 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : ¬(BaireSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact976 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : T0Space (sp6) :=
  propLogic71 _ _ _ Shared03.fact1453 Shared03.fact262 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact465 : ¬(T1Space (sp35)) :=
  propLogic68 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact466 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact467 : ¬(T2Space (sp35)) :=
  propLogic68 _ _ _ Shared01.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact468 : ¬(TopologyByExample.DSpace (sp73)) :=
  propLogic5 _ _ Shared03.fact735 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact469 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic69 _ _ _ fact468 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact470 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact471 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact472 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic68 _ _ _ Shared02.fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact473 : ¬(TopologyByExample.ScottTopologySpace (sp73)) := TopologyByExample.natUpperClosedExt_not_scottTopologySpace
private theorem fact474 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic69 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact475 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact477 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact478 : ¬(CompactSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact479 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact121 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact480 : ¬(PrespectralSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact131 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact481 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic8 _ _ Shared03.fact729 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact482 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic71 _ _ _ Shared02.fact127 fact481 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact483 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic68 _ _ _ Shared02.fact140 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact485 : ¬(Finite (sp35)) :=
  propLogic68 _ _ _ Shared02.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact486 : Countable (sp73) :=
  propLogic8 _ _ Shared03.fact734 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact487 : Countable (sp35) :=
  propLogic71 _ _ _ Shared01.fact646 fact486 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact488 : ¬(FirstCountableTopology (sp35)) :=
  propLogic68 _ _ _ Shared02.fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact489 : ¬(SecondCountableTopology (sp35)) :=
  propLogic68 _ _ _ Shared02.fact145 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact490 : ¬(BaireSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact491 : T0Space (sp73) :=
  propLogic8 _ _ Shared03.fact743 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : T0Space (sp35) :=
  propLogic71 _ _ _ Shared02.fact152 fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp73)))
private theorem fact493 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic22 _ _ fact464 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition494 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h1079 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h1079
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition495 : Nonempty (sp35) := by
  have h1080 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition494
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1080
  have h1078 : Nonempty (sp35) := inferInstance
  exact h1078
private theorem fact496 : ¬(T1Space (sp19)) :=
  have _h1081 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact497 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h1084 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact498 : ¬(T2Space (sp19)) :=
  have _h1087 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact499 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic22 _ _ fact469 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact500 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic22 _ _ fact470 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact501 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic22 _ _ fact471 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact502 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic22 _ _ fact472 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact503 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic22 _ _ fact474 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact504 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic22 _ _ fact475 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact505 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic22 _ _ fact476 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact506 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic22 _ _ fact477 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact507 : CompactSpace (sp19) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact508 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic22 _ _ fact479 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact509 : ¬(PrespectralSpace (sp19)) :=
  propLogic22 _ _ fact480 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact510 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic25 _ _ fact482 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact511 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic22 _ _ fact483 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact512 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h1116 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact513 : ¬(Finite (sp19)) :=
  propLogic22 _ _ fact485 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact514 : Countable (sp19) :=
  propLogic25 _ _ fact487 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact515 : ¬(FirstCountableTopology (sp19)) :=
  propLogic22 _ _ fact488 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact516 : ¬(SecondCountableTopology (sp19)) :=
  propLogic22 _ _ fact489 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact517 : ¬(BaireSpace (sp19)) :=
  propLogic22 _ _ fact490 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact518 : T0Space (sp19) :=
  propLogic25 _ _ fact492 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact519 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic68 _ _ _ Shared03.fact1741 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition520 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1134 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1134
private theorem fact521 : ¬(T1Space (sp73)) :=
  have _h1135 : Nonempty TopologyByExample.NatUpperSpace := condition520
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(T1Space (sp41)) :=
  propLogic69 _ _ _ fact521 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact523 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h1140 : Nonempty TopologyByExample.NatUpperSpace := condition520
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic69 _ _ _ fact523 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact525 : ¬(T2Space (sp73)) :=
  have _h1145 : Nonempty TopologyByExample.NatUpperSpace := condition520
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(T2Space (sp41)) :=
  propLogic69 _ _ _ fact525 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact527 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic69 _ _ _ fact468 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact528 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic5 _ _ Shared03.fact748 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic69 _ _ _ fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact530 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic5 _ _ Shared03.fact742 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic69 _ _ _ fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact532 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic68 _ _ _ Shared03.fact1726 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic69 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact534 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic68 _ _ _ Shared03.fact1729 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact535 : TopologyByExample.CSpace (sp73) :=
  propLogic8 _ _ Shared03.fact727 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : TopologyByExample.CSpace (sp41) :=
  propLogic71 _ _ _ Shared03.fact1736 fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact537 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic8 _ _ Shared03.fact733 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic71 _ _ _ Shared03.fact1738 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact539 : ¬(CompactSpace (sp41)) :=
  propLogic68 _ _ _ Shared03.fact1733 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact540 : LocallyCompactSpace (sp73) :=
  propLogic8 _ _ Shared03.fact732 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : LocallyCompactSpace (sp41) :=
  propLogic71 _ _ _ Shared03.fact1737 fact540 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact542 : ¬(PrespectralSpace (sp41)) :=
  propLogic68 _ _ _ Shared03.fact1728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact543 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic71 _ _ _ Shared03.fact936 fact481 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact544 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic68 _ _ _ Shared01.fact1333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact545 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h1186 : Nonempty TopologyByExample.NatUpperSpace := condition520
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic69 _ _ _ fact545 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact547 : ¬(Finite (sp73)) :=
  propLogic5 _ _ Shared03.fact736 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact548 : ¬(Finite (sp41)) :=
  propLogic69 _ _ _ fact547 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact549 : ¬(Countable (sp41)) :=
  propLogic68 _ _ _ Shared03.fact1725 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact550 : FirstCountableTopology (sp73) :=
  propLogic8 _ _ Shared03.fact737 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact551 : FirstCountableTopology (sp41) :=
  propLogic71 _ _ _ Shared03.fact899 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact552 : SecondCountableTopology (sp73) :=
  propLogic8 _ _ Shared03.fact741 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact553 : SecondCountableTopology (sp41) :=
  propLogic71 _ _ _ Shared03.fact898 fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact554 : ¬(BaireSpace (sp41)) :=
  propLogic68 _ _ _ Shared03.fact922 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact555 : T0Space (sp41) :=
  propLogic71 _ _ _ Shared03.fact926 fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact556 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic22 _ _ fact519 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition557 : Nonempty TopologyByExample.RealScottSpace := by
  have h1211 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition558 : Nonempty (sp41) := by
  have h1212 : Nonempty TopologyByExample.RealScottSpace := condition557
  let : Nonempty TopologyByExample.RealScottSpace := h1212
  have h1210 : Nonempty (sp41) := inferInstance
  exact h1210
private theorem fact559 : ¬(T1Space (sp23)) :=
  have _h1213 : Nonempty (sp41) := condition558
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact560 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1216 : Nonempty (sp41) := condition558
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact561 : ¬(T2Space (sp23)) :=
  have _h1219 : Nonempty (sp41) := condition558
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact562 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic22 _ _ fact527 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact563 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic22 _ _ fact529 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact564 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic22 _ _ fact531 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact565 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic22 _ _ fact532 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact566 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic22 _ _ fact533 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact567 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic22 _ _ fact534 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact568 : TopologyByExample.CSpace (sp23) :=
  propLogic25 _ _ fact536 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact569 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic25 _ _ fact538 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact570 : CompactSpace (sp23) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact571 : LocallyCompactSpace (sp23) :=
  propLogic25 _ _ fact541 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact572 : ¬(PrespectralSpace (sp23)) :=
  propLogic22 _ _ fact542 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact573 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic25 _ _ fact543 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact574 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic22 _ _ fact544 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact575 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1248 : Nonempty (sp41) := condition558
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact576 : ¬(Finite (sp23)) :=
  propLogic22 _ _ fact548 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact577 : ¬(Countable (sp23)) :=
  propLogic22 _ _ fact549 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact578 : FirstCountableTopology (sp23) :=
  propLogic25 _ _ fact551 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact579 : SecondCountableTopology (sp23) :=
  propLogic25 _ _ fact553 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact580 : ¬(BaireSpace (sp23)) :=
  propLogic22 _ _ fact554 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact581 : T0Space (sp23) :=
  propLogic25 _ _ fact555 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact582 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1600 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact583 : ¬(T1Space (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1602 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact584 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1595 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact585 : ¬(T2Space (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1604 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact586 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact587 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic31 _ _ _ fact586 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact588 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact748 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact589 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic31 _ _ _ fact588 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact591 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic31 _ _ _ fact590 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact592 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1571 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact593 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic69 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact594 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic31 _ _ _ fact593 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact595 : TopologyByExample.BSpace (sp73) :=
  propLogic8 _ _ Shared03.fact725 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact596 : TopologyByExample.BSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact725 fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact597 : TopologyByExample.BSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact1573 fact596 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact598 : TopologyByExample.CSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact727 fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact599 : TopologyByExample.CSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact1575 fact598 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact600 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact733 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact601 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact1581 fact600 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact602 : ¬(CompactSpace (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1578 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact603 : LocallyCompactSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact732 fact540 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact604 : LocallyCompactSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact1596 fact603 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact605 : PrespectralSpace (sp73) :=
  propLogic8 _ _ Shared03.fact731 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact606 : PrespectralSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact731 fact605 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact607 : PrespectralSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact1580 fact606 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact608 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact729 fact481 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact609 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact1577 fact608 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact610 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1597 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact611 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1608 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact612 : ¬(Finite (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1584 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact613 : ¬(Countable (sp1)) :=
  propLogic29 _ _ _ Shared02.fact1582 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact614 : FirstCountableTopology (sp43) :=
  propLogic71 _ _ _ Shared03.fact737 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact615 : FirstCountableTopology (sp1) :=
  propLogic70 _ _ _ Shared02.fact1586 fact614 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact616 : SecondCountableTopology (sp43) :=
  propLogic71 _ _ _ Shared03.fact741 fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact617 : SecondCountableTopology (sp1) :=
  propLogic70 _ _ _ Shared02.fact1599 fact616 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact618 : ¬(BaireSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact619 : ¬(BaireSpace (sp1)) :=
  propLogic31 _ _ _ fact618 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact620 : T0Space (sp43) :=
  propLogic71 _ _ _ Shared03.fact743 fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact621 : T0Space (sp1) :=
  propLogic70 _ _ _ Shared02.fact1601 fact620 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp43)))
private theorem fact622 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1113 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact623 : ¬(T1Space (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1114 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact624 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1116 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact625 : ¬(T2Space (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1120 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact626 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic30 _ _ _ fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact627 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic30 _ _ _ fact588 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact628 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic30 _ _ _ fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact629 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1099 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact630 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic30 _ _ _ fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact631 : TopologyByExample.BSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact1100 fact596 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact632 : TopologyByExample.CSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact1101 fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact633 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact1110 fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact634 : CompactSpace (sp73) :=
  propLogic8 _ _ Shared03.fact730 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact635 : CompactSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact730 fact634 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact636 : CompactSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact1107 fact635 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact637 : LocallyCompactSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact1109 fact603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact638 : PrespectralSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact1108 fact606 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact639 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact1106 fact608 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact640 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact641 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact642 : ¬(Finite (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact643 : ¬(Countable (sp12)) :=
  propLogic20 _ _ _ Shared02.fact1098 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact644 : FirstCountableTopology (sp12) :=
  propLogic24 _ _ _ Shared02.fact1112 fact614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact645 : SecondCountableTopology (sp12) :=
  propLogic24 _ _ _ Shared02.fact1097 fact616 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact646 : ¬(BaireSpace (sp12)) :=
  propLogic30 _ _ _ fact618 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact647 : T0Space (sp12) :=
  propLogic24 _ _ _ Shared02.fact1096 fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp43)))
private theorem fact648 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1542 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact649 : ¬(T1Space (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1544 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact650 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1538 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact651 : ¬(T2Space (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1546 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact652 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic31 _ _ _ fact586 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact653 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic31 _ _ _ fact588 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact654 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic31 _ _ _ fact590 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact655 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1518 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact656 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic31 _ _ _ fact593 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact657 : TopologyByExample.BSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1519 fact596 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact658 : TopologyByExample.CSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1520 fact598 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact659 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1526 fact600 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact660 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1523 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact661 : LocallyCompactSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1539 fact603 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact662 : PrespectralSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1525 fact606 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact663 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1522 fact608 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1540 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1550 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact666 : ¬(Finite (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1528 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact667 : Countable (sp43) :=
  propLogic71 _ _ _ Shared03.fact734 fact486 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact668 : Countable (sp3) :=
  propLogic70 _ _ _ Shared03.fact1527 fact667 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact669 : FirstCountableTopology (sp3) :=
  propLogic70 _ _ _ Shared03.fact1529 fact614 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact670 : SecondCountableTopology (sp3) :=
  propLogic70 _ _ _ Shared03.fact1541 fact616 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact671 : ¬(BaireSpace (sp3)) :=
  propLogic31 _ _ _ fact618 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact672 : T0Space (sp3) :=
  propLogic70 _ _ _ Shared03.fact1543 fact620 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp43)))
private theorem fact673 : TopologyByExample.TDSpace (sp73) :=
  propLogic8 _ _ Shared03.fact744 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : TopologyByExample.TDSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact744 fact673 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact675 : TopologyByExample.TDSpace (sp20) :=
  propLogic71 _ _ _ Shared00.fact618 fact674 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact676 : ¬(T1Space (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact677 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact678 : ¬(T2Space (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact679 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic69 _ _ _ fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact680 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic69 _ _ _ fact588 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact681 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic69 _ _ _ fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact682 : AlexandrovDiscrete (sp73) :=
  propLogic1 _ _ Shared03.fact724 (fun _ ↦ «conditional_rule.closed-extension-alexandrov» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : AlexandrovDiscrete (sp43) :=
  propLogic71 _ _ _ Shared03.fact724 fact682 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact684 : AlexandrovDiscrete (sp20) :=
  propLogic71 _ _ _ Shared03.fact1425 fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact685 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic69 _ _ _ fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact686 : TopologyByExample.BSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1501 fact596 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact687 : TopologyByExample.CSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1502 fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact688 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1427 fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact689 : ¬(CompactSpace (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact690 : LocallyCompactSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1426 fact603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact691 : PrespectralSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1524 fact606 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact692 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1475 fact608 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact693 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact694 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact695 : ¬(Finite (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact696 : Countable (sp20) :=
  propLogic71 _ _ _ Shared03.fact1435 fact667 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact697 : FirstCountableTopology (sp20) :=
  propLogic71 _ _ _ Shared03.fact1494 fact614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact698 : SecondCountableTopology (sp20) :=
  propLogic71 _ _ _ Shared03.fact1507 fact616 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact699 : ¬(BaireSpace (sp20)) :=
  propLogic69 _ _ _ fact618 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact700 : T0Space (sp20) :=
  propLogic71 _ _ _ Shared03.fact1452 fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact701 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact702 : ¬(T1Space (sp16)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact703 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact704 : ¬(T2Space (sp16)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact705 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic69 _ _ _ fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact706 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic69 _ _ _ fact588 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact707 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic69 _ _ _ fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact708 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact709 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic69 _ _ _ fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact710 : TopologyByExample.BSpace (sp16) :=
  propLogic71 _ _ _ Shared03.fact210 fact596 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact711 : TopologyByExample.CSpace (sp16) :=
  propLogic71 _ _ _ Shared03.fact211 fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact712 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic71 _ _ _ Shared03.fact213 fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact713 : CompactSpace (sp16) :=
  propLogic71 _ _ _ Shared03.fact200 fact635 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact714 : LocallyCompactSpace (sp16) :=
  propLogic71 _ _ _ Shared03.fact212 fact603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact715 : PrespectralSpace (sp16) :=
  propLogic71 _ _ _ Shared03.fact977 fact606 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact716 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic71 _ _ _ Shared03.fact1521 fact608 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact717 : TopologicalSpace.NoetherianSpace (sp73) :=
  propLogic8 _ _ Shared03.fact728 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact718 : TopologicalSpace.NoetherianSpace (sp43) :=
  propLogic71 _ _ _ Shared03.fact728 fact717 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact719 : TopologicalSpace.NoetherianSpace (sp16) :=
  propLogic71 _ _ _ Shared03.fact193 fact718 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact721 : ¬(Finite (sp16)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact722 : Countable (sp16) :=
  propLogic71 _ _ _ Shared03.fact221 fact667 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact723 : FirstCountableTopology (sp16) :=
  propLogic71 _ _ _ Shared03.fact434 fact614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact724 : SecondCountableTopology (sp16) :=
  propLogic71 _ _ _ Shared03.fact433 fact616 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact725 : ¬(BaireSpace (sp16)) :=
  propLogic69 _ _ _ fact618 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact726 : T0Space (sp16) :=
  propLogic71 _ _ _ Shared03.fact261 fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact727 : ¬(T1Space (sp43)) :=
  propLogic68 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact728 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact729 : ¬(T2Space (sp43)) :=
  propLogic68 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact730 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact731 : ¬(Finite (sp43)) :=
  propLogic68 _ _ _ Shared03.fact736 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp73)))
private theorem fact732 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ Shared03.fact193 Shared03.fact728 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact733 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact734 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic22 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact735 : ¬(T1Space (sp13)) :=
  have _h1569 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1572 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact737 : ¬(T2Space (sp13)) :=
  have _h1575 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact738 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic22 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact739 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic22 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact740 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic22 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact741 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic21 _ _ fact13 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact742 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic28 _ _ _ fact17 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact743 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic22 _ _ fact25 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact744 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic22 _ _ fact27 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact745 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic22 _ _ fact33 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact746 : ¬(CompactSpace (sp13)) :=
  propLogic22 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact747 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic22 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact748 : ¬(PrespectralSpace (sp13)) :=
  propLogic22 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact749 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic22 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact750 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic22 _ _ fact41 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact751 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1604 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact752 : ¬(Finite (sp13)) :=
  propLogic22 _ _ fact46 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact753 : ¬(Countable (sp13)) :=
  propLogic22 _ _ fact47 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact754 : ¬(FirstCountableTopology (sp13)) :=
  propLogic22 _ _ fact50 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact755 : ¬(SecondCountableTopology (sp13)) :=
  propLogic22 _ _ fact54 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact756 : BaireSpace (sp13) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact757 : T0Space (sp13) :=
  propLogic25 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact758 : TopologyByExample.TDSpace (sp25) :=
  propLogic24 _ _ _ fact15 Shared02.fact1163 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(T1Space (sp25)) :=
  propLogic30 _ _ _ Shared02.fact1166 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic30 _ _ _ Shared02.fact1154 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : ¬(T2Space (sp25)) :=
  propLogic30 _ _ _ Shared02.fact1168 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic30 _ _ _ Shared02.fact1147 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic30 _ _ _ Shared02.fact1169 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic30 _ _ _ Shared02.fact1161 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic20 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic20 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic20 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic20 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(CompactSpace (sp25)) :=
  propLogic20 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : ¬(PrespectralSpace (sp25)) :=
  propLogic20 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic30 _ _ _ Shared02.fact1139 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact775 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic20 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact776 : ¬(Finite (sp25)) :=
  propLogic20 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact777 : ¬(Countable (sp25)) :=
  propLogic20 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact778 : ¬(FirstCountableTopology (sp25)) :=
  propLogic20 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : ¬(SecondCountableTopology (sp25)) :=
  propLogic20 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact780 : BaireSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact781 : BaireSpace (sp25) :=
  propLogic24 _ _ _ fact780 Shared02.fact1136 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact782 : T0Space (sp25) :=
  propLogic24 _ _ _ fact19 Shared02.fact1165 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact783 : TopologyByExample.TDSpace (sp47) :=
  propLogic24 _ _ _ fact15 Shared03.fact1220 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact784 : ¬(T1Space (sp47)) :=
  propLogic30 _ _ _ Shared03.fact1223 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact785 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic30 _ _ _ Shared03.fact1217 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact786 : ¬(T2Space (sp47)) :=
  propLogic30 _ _ _ Shared03.fact1224 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact787 : TopologyByExample.DSpace (sp47) :=
  propLogic24 _ _ _ fact85 Shared03.fact1215 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic30 _ _ _ Shared03.fact1225 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic30 _ _ _ Shared03.fact1219 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact790 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact791 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic20 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic20 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic20 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact794 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic20 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact795 : ¬(CompactSpace (sp47)) :=
  propLogic20 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact796 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact797 : ¬(PrespectralSpace (sp47)) :=
  propLogic20 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact798 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic30 _ _ _ Shared03.fact1209 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic20 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic20 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact801 : ¬(Finite (sp47)) :=
  propLogic20 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact802 : ¬(Countable (sp47)) :=
  propLogic20 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact803 : ¬(FirstCountableTopology (sp47)) :=
  propLogic20 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact804 : ¬(SecondCountableTopology (sp47)) :=
  propLogic20 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact805 : BaireSpace (sp47) :=
  propLogic24 _ _ _ fact780 Shared03.fact1208 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact806 : T0Space (sp47) :=
  propLogic24 _ _ _ fact19 Shared03.fact1221 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact807 : TopologyByExample.TDSpace (sp53) :=
  propLogic24 _ _ _ fact15 Shared03.fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact808 : T1Space (sp53) :=
  propLogic24 _ _ _ fact8 Shared02.fact1236 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact809 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic30 _ _ _ Shared02.fact1223 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact810 : ¬(T2Space (sp53)) :=
  propLogic30 _ _ _ Shared02.fact1237 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact811 : TopologyByExample.DSpace (sp53) :=
  propLogic24 _ _ _ fact85 Shared03.fact335 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact812 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic30 _ _ _ Shared03.fact381 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact813 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic30 _ _ _ Shared03.fact363 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact814 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact815 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic20 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact816 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic20 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact817 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic20 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact818 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic20 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact819 : ¬(CompactSpace (sp53)) :=
  propLogic20 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact820 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact821 : ¬(PrespectralSpace (sp53)) :=
  propLogic20 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact822 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic30 _ _ _ Shared03.fact301 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact823 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact824 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic20 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact825 : ¬(Finite (sp53)) :=
  propLogic20 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact826 : ¬(Countable (sp53)) :=
  propLogic20 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact827 : ¬(FirstCountableTopology (sp53)) :=
  propLogic20 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact828 : ¬(SecondCountableTopology (sp53)) :=
  propLogic20 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact829 : BaireSpace (sp53) :=
  propLogic24 _ _ _ fact780 Shared02.fact1204 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact830 : T0Space (sp53) :=
  propLogic24 _ _ _ fact19 Shared03.fact376 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact831 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic69 _ _ _ Shared00.fact1246 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact832 : ¬(T1Space (sp51)) :=
  propLogic69 _ _ _ Shared00.fact1248 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact833 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic69 _ _ _ Shared00.fact1243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact834 : ¬(T2Space (sp51)) :=
  propLogic69 _ _ _ Shared00.fact1250 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact835 : TopologyByExample.DSpace (sp51) :=
  propLogic71 _ _ _ fact85 Shared00.fact1240 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact836 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact837 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic71 _ _ _ fact836 Shared00.fact1252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact838 : TopologyByExample.SoberSpace (sp51) :=
  propLogic71 _ _ _ fact28 Shared00.fact1245 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact839 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic68 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact840 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic68 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact841 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic68 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact842 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic68 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact843 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic68 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact844 : ¬(CompactSpace (sp51)) :=
  propLogic68 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact845 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic68 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact846 : ¬(PrespectralSpace (sp51)) :=
  propLogic68 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact847 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic69 _ _ _ Shared00.fact1237 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact848 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic68 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact849 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic68 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact850 : ¬(Finite (sp51)) :=
  propLogic68 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact851 : ¬(Countable (sp51)) :=
  propLogic68 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact852 : ¬(FirstCountableTopology (sp51)) :=
  propLogic68 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact853 : ¬(SecondCountableTopology (sp51)) :=
  propLogic68 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact854 : BaireSpace (sp51) :=
  propLogic71 _ _ _ fact780 Shared00.fact1236 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact855 : T0Space (sp51) :=
  propLogic71 _ _ _ fact19 Shared00.fact1247 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact856 : TopologyByExample.TDSpace (sp65) :=
  propLogic13 _ _ _ fact15 Shared03.fact1042 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact857 : ¬(T1Space (sp65)) :=
  have _h1817 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic31 _ _ _ Shared03.fact1222 («conditional_rule.product-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact858 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1821 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic120 _ _ _ Shared02.fact878 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact859 : ¬(T2Space (sp65)) :=
  have _h1825 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic31 _ _ _ Shared02.fact886 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact860 : TopologyByExample.DSpace (sp65) :=
  propLogic13 _ _ _ fact85 Shared03.fact1214 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact861 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic13 _ _ _ fact836 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact862 : TopologyByExample.SoberSpace (sp65) :=
  propLogic13 _ _ _ fact28 Shared03.fact1012 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact863 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1835 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1836 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact12 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact864 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1839 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1840 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic32 _ _ _ _ _ fact16 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact865 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1843 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1844 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact24 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact866 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1847 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1848 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact26 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact867 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1851 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1852 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact32 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact868 : ¬(CompactSpace (sp65)) :=
  have _h1855 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1856 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact35 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact869 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1859 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1860 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic72 _ _ _ fact31 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact870 : ¬(PrespectralSpace (sp65)) :=
  have _h1863 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1864 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact23 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact871 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h1867 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1868 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic66 _ _ _ _ _ Shared03.fact1019 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact872 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1871 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1872 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact40 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact873 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1875 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1876 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact874 : ¬(Finite (sp65)) :=
  have _h1879 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1880 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact45 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact875 : ¬(Countable (sp65)) :=
  have _h1883 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ fact44 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact876 : ¬(FirstCountableTopology (sp65)) :=
  have _h1887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic14 _ _ fact49 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact877 : ¬(SecondCountableTopology (sp65)) :=
  have _h1890 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic14 _ _ fact53 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact878 : BaireSpace (sp65) :=
  have _h1893 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1894 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic75 _ _ _ _ _ _ _ fact780 Shared03.fact1009 Shared03.fact1013 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact879 : T0Space (sp65) :=
  propLogic13 _ _ _ fact19 Shared03.fact1011 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact880 : TopologyByExample.TDSpace (sp69) :=
  propLogic46 _ _ _ fact15 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact881 : T1Space (sp69) :=
  propLogic46 _ _ _ fact8 Shared03.fact333 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact882 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h1903 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1904 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic88 _ _ _ Shared03.fact1134 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact883 : ¬(T2Space (sp69)) :=
  have _h1907 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1908 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1146 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact884 : TopologyByExample.DSpace (sp69) :=
  propLogic46 _ _ _ fact85 Shared03.fact334 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact885 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic46 _ _ _ fact836 Shared02.fact1135 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact886 : TopologyByExample.SoberSpace (sp69) :=
  propLogic46 _ _ _ fact28 Shared02.fact1134 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact887 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h1917 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1918 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1114 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact888 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h1921 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1922 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic86 _ _ _ _ _ Shared03.fact1139 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact889 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h1925 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1926 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1117 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact890 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h1929 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1116 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact891 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  have _h1933 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1934 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic68 _ _ _ fact32 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact892 : ¬(CompactSpace (sp69)) :=
  have _h1937 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1938 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic68 _ _ _ fact35 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact893 : ¬(LocallyCompactSpace (sp69)) :=
  have _h1941 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1942 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic137 _ _ _ fact31 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact894 : ¬(PrespectralSpace (sp69)) :=
  have _h1945 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1946 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic68 _ _ _ fact23 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact895 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  have _h1949 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic81 _ _ _ _ _ Shared03.fact298 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact896 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h1953 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1954 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1137 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact897 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h1957 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1958 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1112 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact898 : ¬(Finite (sp69)) :=
  have _h1961 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1962 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1129 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact899 : ¬(Countable (sp69)) :=
  have _h1965 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1966 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1126 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact900 : ¬(FirstCountableTopology (sp69)) :=
  have _h1969 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic14 _ _ fact49 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact901 : ¬(SecondCountableTopology (sp69)) :=
  have _h1972 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic14 _ _ fact53 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact902 : BaireSpace (sp69) :=
  have _h1975 : Nonempty TopologyByExample.MisraE0 := condition218
  have _h1976 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic80 _ _ _ _ _ _ _ fact780 Shared03.fact319 Shared02.fact1135 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact903 : T0Space (sp69) :=
  propLogic46 _ _ _ fact19 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact904 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic5 _ _ fact217 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact905 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic5 _ _ fact223 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact906 : ¬(T1Space (sp4)) :=
  propLogic9 _ _ fact905 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact907 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic5 _ _ fact234 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact908 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic9 _ _ fact907 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact909 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact910 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h1995 : Nonempty (sp33) := condition219
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact911 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic14 _ _ fact910 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact912 : ¬(T2Space (sp4)) :=
  propLogic3 _ _ _ fact909 fact911 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact913 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic5 _ _ fact224 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact914 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic5 _ _ fact225 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact915 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic14 _ _ fact226 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact916 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic134 _ _ _ fact227 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact917 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic5 _ _ fact228 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact918 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic5 _ _ fact229 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact919 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic5 _ _ fact230 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact920 : CompactSpace (sp4) :=
  propLogic8 _ _ fact231 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact921 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic5 _ _ fact232 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact922 : ¬(PrespectralSpace (sp4)) :=
  propLogic5 _ _ fact233 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic5 _ _ fact235 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact924 : LocallyPathConnectedSpace (sp4) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp18)))
private theorem fact925 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ fact924 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact926 : CountablyCompactSpace (sp18) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp33)))
private theorem fact927 : CountablyCompactSpace (sp4) :=
  propLogic8 _ _ fact926 («conditional_rule.closed-extension-countably-compact» (X := (sp18)))
private theorem fact928 : ¬(FirstCountableTopology (sp4)) :=
  propLogic5 _ _ fact239 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact929 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic36 _ _ _ fact927 fact928 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp4)))
private theorem fact930 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ fact925 fact929 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp4)))
private theorem fact931 : ¬(Finite (sp4)) :=
  propLogic5 _ _ fact237 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact932 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact238 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact933 : ¬(SecondCountableTopology (sp4)) :=
  propLogic5 _ _ fact240 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact934 : BaireSpace (sp4) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact935 : T0Space (sp4) :=
  propLogic8 _ _ fact242 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact936 : TopologyByExample.TDSpace (sp40) :=
  propLogic25 _ _ fact880 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition937 : Nonempty (sp69) := by
  have h2049 : Nonempty TopologyByExample.MisraE0 := condition218
  let : Nonempty TopologyByExample.MisraE0 := h2049
  have h2050 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2050
  have h2048 : Nonempty (sp69) := inferInstance
  exact h2048
private theorem fact938 : ¬(T1Space (sp40)) :=
  have _h2051 : Nonempty (sp69) := condition937
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact939 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2054 : Nonempty (sp69) := condition937
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact940 : ¬(T2Space (sp40)) :=
  have _h2057 : Nonempty (sp69) := condition937
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact941 : TopologyByExample.DSpace (sp40) :=
  propLogic25 _ _ fact884 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact942 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic25 _ _ fact885 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact943 : TopologyByExample.SoberSpace (sp40) :=
  propLogic25 _ _ fact886 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact944 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic22 _ _ fact887 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact945 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic22 _ _ fact888 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact946 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic22 _ _ fact889 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact947 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic22 _ _ fact890 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact948 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic22 _ _ fact891 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact949 : CompactSpace (sp40) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact950 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic22 _ _ fact893 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact951 : ¬(PrespectralSpace (sp40)) :=
  propLogic22 _ _ fact894 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact952 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic22 _ _ fact895 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact953 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic22 _ _ fact896 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact954 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2086 : Nonempty (sp69) := condition937
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact955 : ¬(Finite (sp40)) :=
  propLogic22 _ _ fact898 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact956 : ¬(Countable (sp40)) :=
  propLogic22 _ _ fact899 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact957 : ¬(FirstCountableTopology (sp40)) :=
  propLogic22 _ _ fact900 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact958 : ¬(SecondCountableTopology (sp40)) :=
  propLogic22 _ _ fact901 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact959 : BaireSpace (sp40) :=
  propLogic25 _ _ fact902 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact960 : T0Space (sp40) :=
  propLogic25 _ _ fact903 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact961 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic22 _ _ fact243 («conditional_rule.closed-extension-t-d» (X := (sp74)))
private theorem fact962 : ¬(T1Space (sp48)) :=
  have _h2103 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp74)))
private theorem fact963 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2106 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp74)))
private theorem fact964 : ¬(T2Space (sp48)) :=
  have _h2109 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp74)))
private theorem fact965 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic22 _ _ fact247 («conditional_rule.closed-extension-d-space» (X := (sp74)))
private theorem fact966 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic22 _ _ fact248 («conditional_rule.closed-extension-well-filtered» (X := (sp74)))
private theorem fact967 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic22 _ _ fact249 («conditional_rule.closed-extension-sober» (X := (sp74)))
private theorem fact968 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic21 _ _ fact250 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp74)))
private theorem fact969 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic28 _ _ _ fact251 («conditional_rule.closed-extension-scott» (X := (sp74)))
private theorem fact970 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic22 _ _ fact252 («conditional_rule.closed-extension-b-space» (X := (sp74)))
private theorem fact971 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic22 _ _ fact253 («conditional_rule.closed-extension-c-space» (X := (sp74)))
private theorem fact972 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic22 _ _ fact254 («conditional_rule.closed-extension-core-compact» (X := (sp74)))
private theorem fact973 : ¬(CompactSpace (sp48)) :=
  propLogic22 _ _ fact255 («conditional_rule.closed-extension-compact» (X := (sp74)))
private theorem fact974 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic22 _ _ fact256 («conditional_rule.closed-extension-locally-compact» (X := (sp74)))
private theorem fact975 : ¬(PrespectralSpace (sp48)) :=
  propLogic22 _ _ fact257 («conditional_rule.closed-extension-compact-open-basis» (X := (sp74)))
private theorem fact976 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic25 _ _ fact259 («conditional_rule.closed-extension-coherent» (X := (sp74)))
private theorem fact977 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic22 _ _ fact260 («conditional_rule.closed-extension-noetherian» (X := (sp74)))
private theorem fact978 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2138 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp74)))
private theorem fact979 : ¬(Finite (sp48)) :=
  propLogic22 _ _ fact262 («conditional_rule.closed-extension-finite» (X := (sp74)))
private theorem fact980 : ¬(Countable (sp48)) :=
  propLogic22 _ _ fact263 («conditional_rule.closed-extension-countable» (X := (sp74)))
private theorem fact981 : ¬(FirstCountableTopology (sp48)) :=
  propLogic22 _ _ fact264 («conditional_rule.closed-extension-first-countable» (X := (sp74)))
private theorem fact982 : ¬(SecondCountableTopology (sp48)) :=
  propLogic22 _ _ fact265 («conditional_rule.closed-extension-second-countable» (X := (sp74)))
private theorem fact983 : BaireSpace (sp48) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp74)))
private theorem fact984 : T0Space (sp48) :=
  propLogic25 _ _ fact267 («conditional_rule.closed-extension-t0» (X := (sp74)))
private theorem fact985 : TopologyByExample.TDSpace (sp61) :=
  propLogic71 _ _ _ fact15 Shared02.fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact986 : ¬(T1Space (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1101 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1091 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact988 : ¬(T2Space (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1103 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact989 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1082 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact990 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1090 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact991 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1097 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact992 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic68 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact993 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1084 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact994 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic68 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact995 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic68 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact996 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic68 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact997 : ¬(CompactSpace (sp61)) :=
  propLogic68 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact998 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic68 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact999 : ¬(PrespectralSpace (sp61)) :=
  propLogic68 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1000 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic71 _ _ _ fact258 Shared02.fact496 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic68 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1003 : ¬(Finite (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1085 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1004 : ¬(Countable (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1080 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1005 : ¬(FirstCountableTopology (sp61)) :=
  propLogic68 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1006 : ¬(SecondCountableTopology (sp61)) :=
  propLogic69 _ _ _ Shared03.fact1095 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1007 : BaireSpace (sp61) :=
  propLogic71 _ _ _ fact780 Shared03.fact1063 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1008 : T0Space (sp61) :=
  propLogic71 _ _ _ fact19 Shared03.fact1089 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1009 : TopologyByExample.TDSpace (sp57) :=
  propLogic70 _ _ _ fact15 Shared00.fact718 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1010 : ¬(T1Space (sp57)) :=
  propLogic31 _ _ _ Shared00.fact720 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic31 _ _ _ Shared00.fact713 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1012 : ¬(T2Space (sp57)) :=
  propLogic31 _ _ _ Shared00.fact721 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1013 : TopologyByExample.DSpace (sp57) :=
  propLogic70 _ _ _ fact85 Shared00.fact710 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic31 _ _ _ Shared00.fact722 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic31 _ _ _ Shared00.fact717 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic29 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic29 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic29 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1019 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic29 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1020 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1021 : ¬(CompactSpace (sp57)) :=
  propLogic29 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1022 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic29 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1023 : ¬(PrespectralSpace (sp57)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1024 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic70 _ _ _ fact258 Shared00.fact706 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic29 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic29 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1027 : ¬(Finite (sp57)) :=
  propLogic29 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1028 : ¬(Countable (sp57)) :=
  propLogic29 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1029 : ¬(FirstCountableTopology (sp57)) :=
  propLogic29 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1030 : ¬(SecondCountableTopology (sp57)) :=
  propLogic29 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1031 : BaireSpace (sp57) :=
  propLogic70 _ _ _ fact780 Shared00.fact704 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1032 : T0Space (sp57) :=
  propLogic70 _ _ _ fact19 Shared00.fact719 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1033 : TopologyByExample.TDSpace (sp81) :=
  propLogic71 _ _ _ fact15 Shared03.fact367 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1034 : T1Space (sp81) :=
  propLogic71 _ _ _ fact8 Shared03.fact331 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1191 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1036 : ¬(T2Space (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1201 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1037 : TopologyByExample.DSpace (sp81) :=
  propLogic71 _ _ _ fact85 Shared03.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1038 : ¬(TopologyByExample.WellFilteredSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1039 : ¬(TopologyByExample.SoberSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1194 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1173 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1172 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1044 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  propLogic68 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1045 : ¬(CompactSpace (sp81)) :=
  propLogic68 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1046 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic68 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1047 : ¬(PrespectralSpace (sp81)) :=
  propLogic68 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1048 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic71 _ _ _ fact258 Shared00.fact497 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic68 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1205 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1051 : ¬(Finite (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1188 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1052 : ¬(Countable (sp81)) :=
  propLogic69 _ _ _ Shared03.fact1185 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1053 : ¬(FirstCountableTopology (sp81)) :=
  propLogic69 _ _ _ Shared03.fact342 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1054 : ¬(SecondCountableTopology (sp81)) :=
  propLogic69 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1055 : BaireSpace (sp81) :=
  propLogic71 _ _ _ fact780 Shared03.fact1207 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1056 : T0Space (sp81) :=
  propLogic71 _ _ _ fact19 Shared03.fact374 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact1057 : ¬(TopologyByExample.TDSpace (sp76)) :=
  propLogic31 _ _ _ Shared03.fact1807 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1058 : ¬(T1Space (sp76)) :=
  propLogic31 _ _ _ Shared03.fact1812 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1059 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic31 _ _ _ Shared02.fact1470 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1060 : ¬(T2Space (sp76)) :=
  propLogic31 _ _ _ Shared02.fact1474 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1061 : TopologyByExample.DSpace (sp76) :=
  propLogic70 _ _ _ fact85 Shared03.fact1804 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1062 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic70 _ _ _ fact836 Shared03.fact1791 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1063 : TopologyByExample.SoberSpace (sp76) :=
  propLogic70 _ _ _ fact28 Shared03.fact1790 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1064 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic29 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1065 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic29 _ _ _ fact16 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1066 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic29 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1067 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic29 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1068 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1069 : ¬(CompactSpace (sp76)) :=
  propLogic29 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1070 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic29 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1071 : ¬(PrespectralSpace (sp76)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1072 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic70 _ _ _ fact258 Shared02.fact1466 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1073 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic29 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1074 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic29 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1075 : ¬(Finite (sp76)) :=
  propLogic29 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1076 : ¬(Countable (sp76)) :=
  propLogic29 _ _ _ fact44 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1077 : ¬(FirstCountableTopology (sp76)) :=
  propLogic29 _ _ _ fact49 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1078 : ¬(SecondCountableTopology (sp76)) :=
  propLogic29 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1079 : BaireSpace (sp76) :=
  propLogic70 _ _ _ fact780 Shared02.fact1465 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1080 : T0Space (sp76) :=
  propLogic70 _ _ _ fact19 Shared03.fact1803 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1081 : TopologyByExample.TDSpace (sp77) :=
  propLogic8 _ _ fact15 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact1082 : ¬(T1Space (sp77)) :=
  have _h2347 : Nonempty TopologyByExample.MisraE0 := condition218
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h2350 : Nonempty TopologyByExample.MisraE0 := condition218
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact1084 : ¬(T2Space (sp77)) :=
  have _h2353 : Nonempty TopologyByExample.MisraE0 := condition218
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact1085 : TopologyByExample.DSpace (sp77) :=
  propLogic8 _ _ fact85 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact1086 : TopologyByExample.WellFilteredSpace (sp77) :=
  propLogic8 _ _ fact836 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact1087 : TopologyByExample.SoberSpace (sp77) :=
  propLogic8 _ _ fact28 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic14 _ _ fact12 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.MisraE0)))
private theorem fact1089 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic134 _ _ _ fact16 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact1090 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic5 _ _ fact24 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact1091 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic5 _ _ fact26 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact1092 : ¬(TopologyByExample.CoreCompactSpace (sp77)) :=
  propLogic5 _ _ fact32 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact1093 : ¬(CompactSpace (sp77)) :=
  propLogic5 _ _ fact35 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact1094 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic5 _ _ fact31 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact1095 : ¬(PrespectralSpace (sp77)) :=
  propLogic5 _ _ fact23 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact1096 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic8 _ _ fact258 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic5 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact1098 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h2382 : Nonempty TopologyByExample.MisraE0 := condition218
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact1099 : ¬(Finite (sp77)) :=
  propLogic5 _ _ fact45 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact1100 : ¬(Countable (sp77)) :=
  propLogic5 _ _ fact44 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact1101 : ¬(FirstCountableTopology (sp77)) :=
  propLogic5 _ _ fact49 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact1102 : ¬(SecondCountableTopology (sp77)) :=
  propLogic5 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact1103 : BaireSpace (sp77) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact1104 : T0Space (sp77) :=
  propLogic8 _ _ fact19 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact1105 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic5 _ _ fact366 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1106 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic5 _ _ fact371 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1107 : ¬(T1Space (sp24)) :=
  propLogic9 _ _ fact1106 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp24)))
private theorem fact1108 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic5 _ _ fact372 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1109 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic2 _ _ fact1108 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1110 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp49)))
private theorem fact1111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp49)) :=
  have _h2411 : Nonempty (sp74) := condition367
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp74)))
private theorem fact1112 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic14 _ _ fact1111 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp49)))
private theorem fact1113 : ¬(T2Space (sp24)) :=
  propLogic3 _ _ _ fact1110 fact1112 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1114 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic5 _ _ fact373 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1115 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic14 _ _ fact374 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1116 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic134 _ _ _ fact375 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1117 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic5 _ _ fact376 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1118 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic5 _ _ fact377 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1119 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic5 _ _ fact378 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1120 : CompactSpace (sp24) :=
  propLogic8 _ _ fact379 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1121 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic5 _ _ fact380 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1122 : ¬(PrespectralSpace (sp24)) :=
  propLogic5 _ _ fact381 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1123 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic8 _ _ fact382 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1124 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic5 _ _ fact383 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1125 : LocallyPathConnectedSpace (sp24) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp49)))
private theorem fact1126 : LocallyConnectedSpace (sp24) :=
  propLogic1 _ _ fact1125 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp24)))
private theorem fact1127 : CountablyCompactSpace (sp49) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp74)))
private theorem fact1128 : CountablyCompactSpace (sp24) :=
  propLogic8 _ _ fact1127 («conditional_rule.closed-extension-countably-compact» (X := (sp49)))
private theorem fact1129 : ¬(FirstCountableTopology (sp24)) :=
  propLogic5 _ _ fact387 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1130 : ¬(PerfectlyNormalSpace (sp24)) :=
  propLogic36 _ _ _ fact1128 fact1129 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp24)))
private theorem fact1131 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic36 _ _ _ fact1126 fact1130 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp24)))
private theorem fact1132 : ¬(Finite (sp24)) :=
  propLogic5 _ _ fact385 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1133 : ¬(Countable (sp24)) :=
  propLogic5 _ _ fact386 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1134 : ¬(SecondCountableTopology (sp24)) :=
  propLogic5 _ _ fact388 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1135 : BaireSpace (sp24) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1136 : T0Space (sp24) :=
  propLogic8 _ _ fact390 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1137 : TopologyByExample.TDSpace (sp59) :=
  propLogic25 _ _ fact1033 («conditional_rule.open-extension-t-d» (X := (sp81)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1138 : Nonempty (sp81) := by
  have h2465 : Nonempty TopologyByExample.MisraE0 := condition218
  let : Nonempty TopologyByExample.MisraE0 := h2465
  have h2464 : Nonempty (sp81) := inferInstance
  exact h2464
private theorem fact1139 : ¬(T1Space (sp59)) :=
  have _h2466 : Nonempty (sp81) := condition1138
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp81)))
private theorem fact1140 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2469 : Nonempty (sp81) := condition1138
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp81)))
private theorem fact1141 : ¬(T2Space (sp59)) :=
  have _h2472 : Nonempty (sp81) := condition1138
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp81)))
private theorem fact1142 : TopologyByExample.DSpace (sp59) :=
  propLogic25 _ _ fact1037 («conditional_rule.open-extension-d-space» (X := (sp81)))
private theorem fact1143 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic22 _ _ fact1038 («conditional_rule.open-extension-well-filtered» (X := (sp81)))
private theorem fact1144 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic22 _ _ fact1039 («conditional_rule.open-extension-sober» (X := (sp81)))
private theorem fact1145 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic22 _ _ fact1040 («conditional_rule.open-extension-alexandrov» (X := (sp81)))
private theorem fact1146 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic22 _ _ fact1041 («conditional_rule.open-extension-scott» (X := (sp81)))
private theorem fact1147 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic22 _ _ fact1042 («conditional_rule.open-extension-b-space» (X := (sp81)))
private theorem fact1148 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic22 _ _ fact1043 («conditional_rule.open-extension-c-space» (X := (sp81)))
private theorem fact1149 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic22 _ _ fact1044 («conditional_rule.open-extension-core-compact» (X := (sp81)))
private theorem fact1150 : CompactSpace (sp59) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp81)))
private theorem fact1151 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic22 _ _ fact1046 («conditional_rule.open-extension-locally-compact» (X := (sp81)))
private theorem fact1152 : ¬(PrespectralSpace (sp59)) :=
  propLogic22 _ _ fact1047 («conditional_rule.open-extension-compact-open-basis» (X := (sp81)))
private theorem fact1153 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic25 _ _ fact1048 («conditional_rule.open-extension-coherent» (X := (sp81)))
private theorem fact1154 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic22 _ _ fact1049 («conditional_rule.open-extension-noetherian» (X := (sp81)))
private theorem fact1155 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2501 : Nonempty (sp81) := condition1138
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact1156 : ¬(Finite (sp59)) :=
  propLogic22 _ _ fact1051 («conditional_rule.open-extension-finite» (X := (sp81)))
private theorem fact1157 : ¬(Countable (sp59)) :=
  propLogic22 _ _ fact1052 («conditional_rule.open-extension-countable» (X := (sp81)))
private theorem fact1158 : ¬(FirstCountableTopology (sp59)) :=
  propLogic22 _ _ fact1053 («conditional_rule.open-extension-first-countable» (X := (sp81)))
private theorem fact1159 : ¬(SecondCountableTopology (sp59)) :=
  propLogic22 _ _ fact1054 («conditional_rule.open-extension-second-countable» (X := (sp81)))
private theorem fact1160 : BaireSpace (sp59) :=
  propLogic25 _ _ fact1055 («conditional_rule.open-extension-baire» (X := (sp81)))
private theorem fact1161 : T0Space (sp59) :=
  propLogic25 _ _ fact1056 («conditional_rule.open-extension-t0» (X := (sp81)))
private theorem fact1162 : TopologyByExample.TDSpace (sp78) :=
  propLogic25 _ _ fact15 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact1163 : ¬(T1Space (sp78)) :=
  have _h2518 : Nonempty TopologyByExample.MisraE0 := condition218
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact1164 : ¬(TopologyByExample.KCSpace (sp78)) :=
  have _h2521 : Nonempty TopologyByExample.MisraE0 := condition218
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact1165 : ¬(T2Space (sp78)) :=
  have _h2524 : Nonempty TopologyByExample.MisraE0 := condition218
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact1166 : TopologyByExample.DSpace (sp78) :=
  propLogic25 _ _ fact85 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact1167 : TopologyByExample.WellFilteredSpace (sp78) :=
  propLogic25 _ _ fact836 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact1168 : TopologyByExample.SoberSpace (sp78) :=
  propLogic25 _ _ fact28 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact1169 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic22 _ _ fact12 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact1170 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  propLogic22 _ _ fact16 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact1171 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic22 _ _ fact24 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact1172 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic22 _ _ fact26 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact1173 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  propLogic22 _ _ fact32 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact1174 : CompactSpace (sp78) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact1175 : ¬(LocallyCompactSpace (sp78)) :=
  propLogic22 _ _ fact31 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact1176 : ¬(PrespectralSpace (sp78)) :=
  propLogic22 _ _ fact23 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact1177 : TopologyByExample.CoherentSpace (sp78) :=
  propLogic25 _ _ fact258 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact1178 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic22 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact1179 : ¬(ZeroDimensionalSpace (sp78)) :=
  have _h2553 : Nonempty TopologyByExample.MisraE0 := condition218
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact1180 : ¬(Finite (sp78)) :=
  propLogic22 _ _ fact45 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact1181 : ¬(Countable (sp78)) :=
  propLogic22 _ _ fact44 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact1182 : ¬(FirstCountableTopology (sp78)) :=
  propLogic22 _ _ fact49 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact1183 : ¬(SecondCountableTopology (sp78)) :=
  propLogic22 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact1184 : BaireSpace (sp78) :=
  propLogic25 _ _ fact780 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact1185 : T0Space (sp78) :=
  propLogic25 _ _ fact19 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact1186 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic22 _ _ fact440 («conditional_rule.closed-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1187 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2572 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1188 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := by
  have h2573 : Nonempty TopologyByExample.KhalimskyLine := condition1187
  let : Nonempty TopologyByExample.KhalimskyLine := h2573
  have h2574 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  let : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := h2574
  have h2571 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := inferInstance
  exact h2571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1189 : Nonempty (sp6) := by
  have h2575 : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := condition1188
  let : Nonempty ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) := h2575
  have h2570 : Nonempty (sp6) := inferInstance
  exact h2570
private theorem fact1190 : ¬(T1Space (sp0)) :=
  have _h2576 : Nonempty (sp6) := condition1189
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp6)))
private theorem fact1191 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2579 : Nonempty (sp6) := condition1189
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp6)))
private theorem fact1192 : ¬(T2Space (sp0)) :=
  have _h2582 : Nonempty (sp6) := condition1189
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp6)))
private theorem fact1193 : TopologyByExample.DSpace (sp0) :=
  propLogic25 _ _ fact444 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1194 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic22 _ _ fact445 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1195 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic22 _ _ fact446 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1196 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic21 _ _ fact447 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1197 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic28 _ _ _ fact448 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1198 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic22 _ _ fact449 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1199 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic22 _ _ fact450 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1200 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic25 _ _ fact451 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1201 : ¬(CompactSpace (sp0)) :=
  propLogic22 _ _ fact452 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1202 : LocallyCompactSpace (sp0) :=
  propLogic25 _ _ fact453 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1203 : PrespectralSpace (sp0) :=
  propLogic25 _ _ fact454 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1204 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic22 _ _ fact455 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1205 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic22 _ _ fact456 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1206 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2611 : Nonempty (sp6) := condition1189
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1207 : ¬(Finite (sp0)) :=
  propLogic22 _ _ fact458 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1208 : Countable (sp0) :=
  propLogic25 _ _ fact459 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1209 : ¬(FirstCountableTopology (sp0)) :=
  propLogic22 _ _ fact460 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1210 : ¬(SecondCountableTopology (sp0)) :=
  propLogic22 _ _ fact461 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1211 : BaireSpace (sp0) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1212 : T0Space (sp0) :=
  propLogic25 _ _ fact463 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1213 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic22 _ _ fact464 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1214 : ¬(T1Space (sp17)) :=
  have _h2628 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1215 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2631 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1216 : ¬(T2Space (sp17)) :=
  have _h2634 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1217 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic22 _ _ fact469 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1218 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic22 _ _ fact470 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1219 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic22 _ _ fact471 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1220 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic21 _ _ fact472 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1221 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic28 _ _ _ fact474 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1222 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic22 _ _ fact475 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1223 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic22 _ _ fact476 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1224 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic22 _ _ fact477 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1225 : ¬(CompactSpace (sp17)) :=
  propLogic22 _ _ fact478 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1226 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic22 _ _ fact479 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1227 : ¬(PrespectralSpace (sp17)) :=
  propLogic22 _ _ fact480 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1228 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic25 _ _ fact482 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1229 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic22 _ _ fact483 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1230 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2663 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1231 : ¬(Finite (sp17)) :=
  propLogic22 _ _ fact485 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1232 : Countable (sp17) :=
  propLogic25 _ _ fact487 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1233 : ¬(FirstCountableTopology (sp17)) :=
  propLogic22 _ _ fact488 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1234 : ¬(SecondCountableTopology (sp17)) :=
  propLogic22 _ _ fact489 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1235 : BaireSpace (sp17) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1236 : T0Space (sp17) :=
  propLogic25 _ _ fact492 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1237 : ¬(T2Space (sp70)) :=
  propLogic69 _ _ _ Shared00.fact699 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1238 : TopologyByExample.SoberSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1377 Shared00.fact695 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1239 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic68 _ _ _ Shared02.fact841 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1240 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic68 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1241 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic68 _ _ _ Shared02.fact844 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1242 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic68 _ _ _ Shared02.fact843 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1243 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1378 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1244 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1245 : ¬(PrespectralSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1246 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic68 _ _ _ Shared02.fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1247 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic69 _ _ _ Shared00.fact701 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1248 : ¬(Finite (sp70)) :=
  propLogic68 _ _ _ Shared02.fact859 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1249 : ¬(FirstCountableTopology (sp70)) :=
  propLogic69 _ _ _ Shared00.fact658 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1250 : ¬(SecondCountableTopology (sp70)) :=
  propLogic69 _ _ _ Shared00.fact694 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1251 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic5 _ _ fact493 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1252 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic5 _ _ fact499 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1253 : ¬(T1Space (sp5)) :=
  propLogic9 _ _ fact1252 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1254 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic5 _ _ fact500 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic2 _ _ fact1254 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp5)))
private theorem fact1256 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp19)))
private theorem fact1257 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp19)) :=
  have _h2720 : Nonempty (sp35) := condition495
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact1258 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic14 _ _ fact1257 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp19)))
private theorem fact1259 : ¬(T2Space (sp5)) :=
  propLogic3 _ _ _ fact1256 fact1258 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1260 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic5 _ _ fact501 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1261 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic14 _ _ fact502 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1262 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic134 _ _ _ fact503 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1263 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic5 _ _ fact504 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1264 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic5 _ _ fact505 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1265 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic5 _ _ fact506 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1266 : CompactSpace (sp5) :=
  propLogic8 _ _ fact507 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1267 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic5 _ _ fact508 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1268 : ¬(PrespectralSpace (sp5)) :=
  propLogic5 _ _ fact509 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1269 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic8 _ _ fact510 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1270 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic5 _ _ fact511 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1271 : LocallyPathConnectedSpace (sp5) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp19)))
private theorem fact1272 : LocallyConnectedSpace (sp5) :=
  propLogic1 _ _ fact1271 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp5)))
private theorem fact1273 : CountablyCompactSpace (sp19) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp35)))
private theorem fact1274 : CountablyCompactSpace (sp5) :=
  propLogic8 _ _ fact1273 («conditional_rule.closed-extension-countably-compact» (X := (sp19)))
private theorem fact1275 : ¬(FirstCountableTopology (sp5)) :=
  propLogic5 _ _ fact515 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1276 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic36 _ _ _ fact1274 fact1275 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp5)))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ fact1272 fact1276 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp5)))
private theorem fact1278 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact513 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1279 : Countable (sp5) :=
  propLogic8 _ _ fact514 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1280 : ¬(SecondCountableTopology (sp5)) :=
  propLogic5 _ _ fact516 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1281 : BaireSpace (sp5) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1282 : T0Space (sp5) :=
  propLogic8 _ _ fact518 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1283 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
private theorem fact1284 : T2Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1283 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
private theorem fact1285 : T1Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1284 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
private theorem fact1286 : TopologyByExample.TDSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1285 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MichaelLine)))
private theorem fact1287 : TopologyByExample.KCSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1284 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MichaelLine)))
private theorem fact1288 : TopologyByExample.DSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1285 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact1289 : TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact1287 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MichaelLine)))
private theorem fact1290 : TopologyByExample.SoberSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1284 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MichaelLine)))
private theorem fact1291 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
private theorem fact1292 : ¬(LocallyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1291 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1293 : ¬(AlexandrovDiscrete TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1292 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1294 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine) :=
  propLogic23 _ _ _ fact1286 fact1293 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MichaelLine)))
private theorem fact1295 : ¬(TopologyByExample.CSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1292 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1296 : ¬(TopologyByExample.BSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1295 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact1297 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine) :=
  propLogic7 _ _ _ fact1290 fact1292 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1298 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1291 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1299 : ¬(PrespectralSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1292 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1300 : TopologyByExample.CoherentSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1287 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MichaelLine)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine) :=
  propLogic9 _ _ fact1298 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1302 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
private theorem fact1303 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) := TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
private theorem fact1304 : ¬(Finite TopologyByExample.MichaelLine) :=
  propLogic9 _ _ fact1303 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.MichaelLine)))
private theorem fact1305 : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_locallyCountable
private theorem fact1306 : ¬(Countable TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact1305 (fun _ ↦ «conditional_rule.countable-implies-locally-countable» (X := (TopologyByExample.MichaelLine)))
private theorem fact1307 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
private theorem fact1308 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
private theorem fact1309 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic9 _ _ fact1308 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
private theorem fact1310 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic9 _ _ fact1309 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact1311 : BaireSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instBaireSpace
private theorem fact1312 : T0Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1285 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
private theorem fact1313 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1314 : ¬(T1Space (sp7)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1315 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1316 : ¬(T2Space (sp7)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1317 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic69 _ _ _ Shared01.fact1162 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic30 _ _ _ fact1317 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic69 _ _ _ Shared01.fact1180 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1320 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic30 _ _ _ fact1319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1321 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic69 _ _ _ Shared01.fact1173 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1322 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic30 _ _ _ fact1321 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1324 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2839 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2839
private theorem fact1325 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h2840 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1324
  have _h2841 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic86 _ _ _ _ _ Shared03.fact1139 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic69 _ _ _ fact1325 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1327 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic30 _ _ _ fact1326 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1328 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h2848 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1324
  have _h2849 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1117 («conditional_rule.product-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic69 _ _ _ fact1328 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1330 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic30 _ _ _ fact1329 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h2856 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1324
  have _h2857 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1116 («conditional_rule.product-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic69 _ _ _ fact1331 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1333 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic30 _ _ _ fact1332 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1334 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact709 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1335 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic71 _ _ _ Shared03.fact1427 fact1334 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1336 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact213 fact1335 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1337 : ¬(CompactSpace (sp28)) :=
  propLogic68 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1338 : ¬(CompactSpace (sp7)) :=
  propLogic30 _ _ _ fact1337 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1339 : LocallyCompactSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact708 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1340 : LocallyCompactSpace (sp28) :=
  propLogic71 _ _ _ Shared03.fact1426 fact1339 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1341 : LocallyCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact212 fact1340 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1342 : PrespectralSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact702 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1343 : PrespectralSpace (sp28) :=
  propLogic71 _ _ _ Shared03.fact1524 fact1342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1344 : PrespectralSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact977 fact1343 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1345 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic69 _ _ _ Shared01.fact1160 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1346 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic30 _ _ _ fact1345 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1347 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic68 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1348 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic30 _ _ _ fact1347 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1349 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1350 : ¬(Finite (sp7)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1351 : ¬(Countable (sp60)) :=
  have _h2898 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1324
  have _h2899 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1126 («conditional_rule.product-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : ¬(Countable (sp28)) :=
  propLogic69 _ _ _ fact1351 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1353 : ¬(Countable (sp7)) :=
  propLogic30 _ _ _ fact1352 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1354 : FirstCountableTopology (sp28) :=
  propLogic71 _ _ _ Shared03.fact1494 Shared01.fact1165 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1355 : FirstCountableTopology (sp7) :=
  propLogic24 _ _ _ Shared03.fact434 fact1354 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1356 : SecondCountableTopology (sp28) :=
  propLogic71 _ _ _ Shared03.fact1507 Shared01.fact1169 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1357 : SecondCountableTopology (sp7) :=
  propLogic24 _ _ _ Shared03.fact433 fact1356 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1358 : BaireSpace (sp28) :=
  propLogic71 _ _ _ Shared03.fact1551 Shared01.fact1159 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1359 : BaireSpace (sp7) :=
  propLogic24 _ _ _ Shared00.fact642 fact1358 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1360 : T0Space (sp28) :=
  propLogic71 _ _ _ Shared03.fact1452 Shared01.fact1176 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1361 : T0Space (sp7) :=
  propLogic24 _ _ _ Shared03.fact261 fact1360 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact1362 : TopologyByExample.TDSpace (sp28) :=
  propLogic71 _ _ _ Shared00.fact618 Shared01.fact1175 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1363 : ¬(T1Space (sp28)) :=
  propLogic68 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1364 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic68 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1365 : ¬(T2Space (sp28)) :=
  propLogic68 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1366 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h2929 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1324
  have _h2930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1114 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1367 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic69 _ _ _ fact1366 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1368 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic68 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1369 : ¬(Finite (sp28)) :=
  propLogic68 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp60)))
private theorem fact1370 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1371 : ¬(T1Space (sp27)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1372 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1373 : ¬(T2Space (sp27)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1374 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic69 _ _ _ Shared01.fact1162 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1375 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic69 _ _ _ Shared01.fact1180 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1376 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic69 _ _ _ Shared01.fact1173 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic69 _ _ _ fact1325 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic69 _ _ _ fact1328 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic69 _ _ _ fact1331 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1381 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic71 _ _ _ Shared03.fact213 fact1334 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1382 : CompactSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact701 Shared03.fact1122 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1383 : CompactSpace (sp27) :=
  propLogic71 _ _ _ Shared03.fact200 fact1382 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1384 : LocallyCompactSpace (sp27) :=
  propLogic71 _ _ _ Shared03.fact212 fact1339 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1385 : PrespectralSpace (sp27) :=
  propLogic71 _ _ _ Shared03.fact977 fact1342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1386 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic69 _ _ _ Shared01.fact1160 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1387 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h2973 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1324
  have _h2974 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1137 («conditional_rule.product-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1388 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic69 _ _ _ fact1387 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1389 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1390 : ¬(Finite (sp27)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1391 : ¬(Countable (sp27)) :=
  propLogic69 _ _ _ fact1351 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1392 : FirstCountableTopology (sp27) :=
  propLogic71 _ _ _ Shared03.fact434 Shared01.fact1165 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1393 : SecondCountableTopology (sp27) :=
  propLogic71 _ _ _ Shared03.fact433 Shared01.fact1169 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1394 : BaireSpace (sp27) :=
  propLogic71 _ _ _ Shared00.fact642 Shared01.fact1159 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1395 : T0Space (sp27) :=
  propLogic71 _ _ _ Shared03.fact261 Shared01.fact1176 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1396 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2992 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1324
  have _h2993 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1112 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1397 : ¬(Finite (sp60)) :=
  have _h2996 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1324
  have _h2997 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition194
  propLogic69 _ _ _ Shared03.fact1129 («conditional_rule.product-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1398 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic22 _ _ fact519 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1399 : ¬(T1Space (sp21)) :=
  have _h3002 : Nonempty (sp41) := condition558
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1400 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3005 : Nonempty (sp41) := condition558
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1401 : ¬(T2Space (sp21)) :=
  have _h3008 : Nonempty (sp41) := condition558
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1402 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic22 _ _ fact527 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1403 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic22 _ _ fact529 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1404 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic22 _ _ fact531 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1405 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic21 _ _ fact532 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1406 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic28 _ _ _ fact533 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1407 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic22 _ _ fact534 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1408 : TopologyByExample.CSpace (sp21) :=
  propLogic25 _ _ fact536 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1409 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic25 _ _ fact538 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1410 : ¬(CompactSpace (sp21)) :=
  propLogic22 _ _ fact539 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1411 : LocallyCompactSpace (sp21) :=
  propLogic25 _ _ fact541 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1412 : ¬(PrespectralSpace (sp21)) :=
  propLogic22 _ _ fact542 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1413 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic25 _ _ fact543 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1414 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic22 _ _ fact544 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1415 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3037 : Nonempty (sp41) := condition558
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1416 : ¬(Finite (sp21)) :=
  propLogic22 _ _ fact548 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1417 : ¬(Countable (sp21)) :=
  propLogic22 _ _ fact549 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1418 : FirstCountableTopology (sp21) :=
  propLogic25 _ _ fact551 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1419 : SecondCountableTopology (sp21) :=
  propLogic25 _ _ fact553 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1420 : BaireSpace (sp21) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1421 : T0Space (sp21) :=
  propLogic25 _ _ fact555 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1422 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact1282 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1423 : ¬(T1Space (sp32)) :=
  propLogic69 _ _ _ fact521 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1424 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic69 _ _ _ fact523 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1425 : ¬(T2Space (sp32)) :=
  propLogic69 _ _ _ fact525 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1426 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic69 _ _ _ fact468 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1427 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic69 _ _ _ fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1428 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic69 _ _ _ fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1429 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic68 _ _ _ Shared03.fact1256 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1430 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic69 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1431 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact1260 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1432 : TopologyByExample.CSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact1262 fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1433 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact1273 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1434 : CompactSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact1270 fact634 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1435 : LocallyCompactSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact1263 fact540 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1436 : ¬(PrespectralSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact1259 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1437 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact1763 fact481 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1438 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact1902 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1439 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic69 _ _ _ fact545 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1440 : ¬(Finite (sp32)) :=
  propLogic69 _ _ _ fact547 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1441 : ¬(Countable (sp32)) :=
  propLogic68 _ _ _ Shared03.fact1255 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1442 : FirstCountableTopology (sp32) :=
  propLogic71 _ _ _ Shared03.fact1275 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1443 : SecondCountableTopology (sp32) :=
  propLogic71 _ _ _ Shared03.fact1254 fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1444 : BaireSpace (sp73) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact1445 : BaireSpace (sp32) :=
  propLogic71 _ _ _ Shared03.fact1758 fact1444 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1446 : T0Space (sp32) :=
  propLogic71 _ _ _ Shared03.fact1253 fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp73)))
private theorem fact1447 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact1113 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1448 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic69 _ _ _ fact1447 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1449 : ¬(T1Space (sp11)) :=
  propLogic68 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic68 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1451 : ¬(T2Space (sp11)) :=
  propLogic68 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1452 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic69 _ _ _ fact468 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1453 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic69 _ _ _ fact1452 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1454 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic69 _ _ _ fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1455 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic69 _ _ _ fact1454 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1456 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic69 _ _ _ fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1457 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic69 _ _ _ fact1456 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1458 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic68 _ _ _ Shared02.fact1099 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1459 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic69 _ _ _ fact1458 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1460 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic69 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1461 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic69 _ _ _ fact1460 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1462 : TopologyByExample.BSpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact1100 fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1463 : TopologyByExample.BSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact1501 fact1462 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1464 : TopologyByExample.CSpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact1101 fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1465 : TopologyByExample.CSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact1502 fact1464 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1466 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact1110 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1467 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact1427 fact1466 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1468 : ¬(CompactSpace (sp11)) :=
  propLogic68 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1469 : LocallyCompactSpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact1109 fact540 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1470 : LocallyCompactSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact1426 fact1469 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1471 : PrespectralSpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact1108 fact605 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1472 : PrespectralSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact1524 fact1471 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1473 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact1106 fact481 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1474 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact1475 fact1473 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1475 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic68 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1476 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic68 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1477 : ¬(Finite (sp11)) :=
  propLogic68 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1478 : ¬(Countable (sp36)) :=
  propLogic68 _ _ _ Shared02.fact1098 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1479 : ¬(Countable (sp11)) :=
  propLogic69 _ _ _ fact1478 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1480 : FirstCountableTopology (sp36) :=
  propLogic71 _ _ _ Shared02.fact1112 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1481 : FirstCountableTopology (sp11) :=
  propLogic71 _ _ _ Shared03.fact1494 fact1480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1482 : SecondCountableTopology (sp36) :=
  propLogic71 _ _ _ Shared02.fact1097 fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1483 : SecondCountableTopology (sp11) :=
  propLogic71 _ _ _ Shared03.fact1507 fact1482 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1484 : BaireSpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact1105 fact1444 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1485 : BaireSpace (sp11) :=
  propLogic71 _ _ _ Shared03.fact1551 fact1484 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1486 : T0Space (sp36) :=
  propLogic71 _ _ _ Shared02.fact1096 fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1487 : T0Space (sp11) :=
  propLogic71 _ _ _ Shared03.fact1452 fact1486 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp36)))
private theorem fact1488 : ¬(T1Space (sp36)) :=
  propLogic69 _ _ _ fact521 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1489 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic69 _ _ _ fact523 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1490 : ¬(T2Space (sp36)) :=
  propLogic69 _ _ _ fact525 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1491 : CompactSpace (sp36) :=
  propLogic71 _ _ _ Shared02.fact1107 fact634 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1492 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic68 _ _ _ Shared02.fact1118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1493 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic69 _ _ _ fact545 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1494 : ¬(Finite (sp36)) :=
  propLogic69 _ _ _ fact547 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp73)))
private theorem fact1495 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic69 _ _ _ Shared02.fact1748 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1496 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic69 _ _ _ fact1495 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1497 : ¬(T1Space (sp30)) :=
  propLogic68 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1498 : ¬(T1Space (sp9)) :=
  propLogic69 _ _ _ fact1497 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1499 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1500 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic69 _ _ _ fact1499 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1501 : ¬(T2Space (sp30)) :=
  propLogic68 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1502 : ¬(T2Space (sp9)) :=
  propLogic69 _ _ _ fact1501 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1503 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1504 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic69 _ _ _ fact1503 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1505 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1506 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic69 _ _ _ fact1505 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1508 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic69 _ _ _ fact1507 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1509 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic68 _ _ _ Shared02.fact841 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1510 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1511 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact844 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1512 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact843 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1513 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic68 _ _ _ Shared03.fact1378 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1514 : ¬(CompactSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1515 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic68 _ _ _ Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1516 : ¬(PrespectralSpace (sp9)) :=
  propLogic68 _ _ _ Shared03.fact1372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1517 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic69 _ _ _ Shared02.fact1722 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1518 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic69 _ _ _ fact1517 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1519 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1520 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1521 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic69 _ _ _ fact1520 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1522 : ¬(Finite (sp9)) :=
  propLogic68 _ _ _ Shared02.fact859 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1523 : Countable (sp30) :=
  propLogic71 _ _ _ Shared03.fact710 Shared02.fact1734 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1524 : Countable (sp9) :=
  propLogic71 _ _ _ Shared03.fact1381 fact1523 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1525 : FirstCountableTopology (sp30) :=
  propLogic71 _ _ _ Shared03.fact713 Shared02.fact1737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1526 : FirstCountableTopology (sp9) :=
  propLogic71 _ _ _ Shared03.fact1388 fact1525 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1527 : SecondCountableTopology (sp30) :=
  propLogic71 _ _ _ Shared03.fact716 Shared02.fact1745 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1528 : SecondCountableTopology (sp9) :=
  propLogic71 _ _ _ Shared02.fact863 fact1527 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1529 : BaireSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact697 Shared00.fact1194 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1530 : BaireSpace (sp9) :=
  propLogic71 _ _ _ Shared03.fact1365 fact1529 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1531 : T0Space (sp30) :=
  propLogic71 _ _ _ Shared03.fact717 Shared02.fact1750 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1532 : T0Space (sp9) :=
  propLogic71 _ _ _ Shared03.fact1399 fact1531 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp30)))
private theorem fact1533 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic69 _ _ _ Shared02.fact1748 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1534 : ¬(T1Space (sp37)) :=
  propLogic69 _ _ _ Shared00.fact1219 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1535 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic69 _ _ _ Shared00.fact1208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1536 : ¬(T2Space (sp37)) :=
  propLogic69 _ _ _ Shared00.fact1220 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1537 : TopologyByExample.DSpace (sp37) :=
  propLogic71 _ _ _ Shared03.fact1409 Shared00.fact1204 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1538 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic71 _ _ _ Shared02.fact866 Shared00.fact1222 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1539 : TopologyByExample.SoberSpace (sp37) :=
  propLogic71 _ _ _ Shared03.fact1377 Shared00.fact1216 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1540 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic68 _ _ _ Shared02.fact841 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1541 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic68 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1542 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic68 _ _ _ Shared02.fact844 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1543 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic68 _ _ _ Shared02.fact843 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1544 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact1378 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1545 : ¬(CompactSpace (sp37)) :=
  propLogic68 _ _ _ Shared02.fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1546 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1547 : ¬(PrespectralSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact1372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1548 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic69 _ _ _ Shared02.fact1722 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1549 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic68 _ _ _ Shared02.fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1550 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic69 _ _ _ Shared00.fact1223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1551 : ¬(Finite (sp37)) :=
  propLogic68 _ _ _ Shared02.fact859 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1552 : Countable (sp37) :=
  propLogic71 _ _ _ Shared03.fact1381 Shared02.fact1734 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1553 : FirstCountableTopology (sp37) :=
  propLogic71 _ _ _ Shared03.fact1388 Shared02.fact1737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1554 : SecondCountableTopology (sp37) :=
  propLogic71 _ _ _ Shared02.fact863 Shared02.fact1745 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1555 : BaireSpace (sp37) :=
  propLogic71 _ _ _ Shared03.fact1365 Shared00.fact1194 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1556 : T0Space (sp37) :=
  propLogic71 _ _ _ Shared03.fact1399 Shared02.fact1750 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1557 : TopologyByExample.TDSpace (sp63) :=
  propLogic13 _ _ _ Shared03.fact1415 Shared03.fact1042 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1558 : Nonempty TopologyByExample.MetricFan := by
  have h3324 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h3324
private theorem fact1559 : ¬(T1Space (sp63)) :=
  have _h3325 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3326 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic31 _ _ _ Shared03.fact1222 («conditional_rule.product-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1560 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3329 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3330 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic120 _ _ _ Shared02.fact878 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1561 : ¬(T2Space (sp63)) :=
  have _h3333 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3334 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic31 _ _ _ Shared02.fact886 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1562 : TopologyByExample.DSpace (sp63) :=
  propLogic13 _ _ _ Shared03.fact1409 Shared03.fact1214 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1563 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic13 _ _ _ Shared02.fact866 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1564 : TopologyByExample.SoberSpace (sp63) :=
  propLogic13 _ _ _ Shared03.fact1377 Shared03.fact1012 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1565 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h3343 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3344 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ Shared02.fact841 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1566 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h3347 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3348 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic32 _ _ _ _ _ Shared02.fact862 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1567 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h3351 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3352 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ Shared02.fact844 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1568 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h3355 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3356 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ Shared02.fact843 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1569 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h3359 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3360 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ Shared03.fact1378 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1570 : ¬(CompactSpace (sp63)) :=
  have _h3363 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3364 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ Shared02.fact852 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1571 : ¬(LocallyCompactSpace (sp63)) :=
  have _h3367 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3368 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic72 _ _ _ Shared03.fact1371 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1572 : ¬(PrespectralSpace (sp63)) :=
  have _h3371 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3372 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ Shared03.fact1372 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1573 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h3375 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3376 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic66 _ _ _ _ _ Shared03.fact1019 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1574 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h3379 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3380 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ Shared02.fact861 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1575 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3383 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3384 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic31 _ _ _ Shared02.fact888 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1576 : ¬(Finite (sp63)) :=
  have _h3387 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3388 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic29 _ _ _ Shared02.fact859 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1577 : Countable (sp63) :=
  propLogic13 _ _ _ Shared03.fact1381 Shared03.fact1028 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1578 : FirstCountableTopology (sp63) :=
  propLogic13 _ _ _ Shared03.fact1388 Shared03.fact1032 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1579 : SecondCountableTopology (sp63) :=
  propLogic13 _ _ _ Shared02.fact863 Shared03.fact1038 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1580 : BaireSpace (sp63) :=
  have _h3397 : Nonempty TopologyByExample.MetricFan := condition1558
  have _h3398 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition135
  propLogic75 _ _ _ _ _ _ _ Shared03.fact1365 Shared03.fact1009 Shared03.fact1013 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1581 : T0Space (sp63) :=
  propLogic13 _ _ _ Shared03.fact1399 Shared03.fact1011 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1582 : TopologyByExample.TDSpace (sp72) :=
  propLogic70 _ _ _ Shared03.fact1415 Shared03.fact1321 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1583 : T1Space (sp72) :=
  propLogic70 _ _ _ Shared03.fact1384 Shared03.fact1309 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1584 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic31 _ _ _ Shared03.fact1680 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1585 : ¬(T2Space (sp72)) :=
  propLogic31 _ _ _ Shared02.fact1441 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1586 : TopologyByExample.DSpace (sp72) :=
  propLogic70 _ _ _ Shared03.fact1409 Shared03.fact1310 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1587 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic70 _ _ _ Shared02.fact866 Shared03.fact1691 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1588 : TopologyByExample.SoberSpace (sp72) :=
  propLogic70 _ _ _ Shared03.fact1377 Shared03.fact1690 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1589 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic29 _ _ _ Shared02.fact841 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1590 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic29 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1591 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic29 _ _ _ Shared02.fact844 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1592 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic29 _ _ _ Shared02.fact843 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1593 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact1378 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1594 : ¬(CompactSpace (sp72)) :=
  propLogic29 _ _ _ Shared02.fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1595 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1596 : ¬(PrespectralSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact1372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1597 : ¬(TopologyByExample.CoherentSpace (sp72)) :=
  propLogic31 _ _ _ Shared03.fact1296 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1598 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic29 _ _ _ Shared02.fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1599 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic31 _ _ _ Shared02.fact1447 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1600 : ¬(Finite (sp72)) :=
  propLogic29 _ _ _ Shared02.fact859 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1601 : Countable (sp72) :=
  propLogic70 _ _ _ Shared03.fact1381 Shared03.fact1307 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1602 : FirstCountableTopology (sp72) :=
  propLogic70 _ _ _ Shared03.fact1388 Shared03.fact1748 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1603 : SecondCountableTopology (sp72) :=
  propLogic70 _ _ _ Shared02.fact863 Shared03.fact1305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1604 : BaireSpace (sp72) :=
  propLogic70 _ _ _ Shared03.fact1365 Shared03.fact1422 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1605 : T0Space (sp72) :=
  propLogic70 _ _ _ Shared03.fact1399 Shared03.fact1324 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1606 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic22 _ _ fact1496 («conditional_rule.open-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1607 : Nonempty (sp9) := by
  have h3454 : Nonempty TopologyByExample.MetricFan := condition1558
  let : Nonempty TopologyByExample.MetricFan := h3454
  have h3453 : Nonempty (sp9) := inferInstance
  exact h3453
private theorem fact1608 : ¬(T1Space (sp2)) :=
  have _h3455 : Nonempty (sp9) := condition1607
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp9)))
private theorem fact1609 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3458 : Nonempty (sp9) := condition1607
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp9)))
private theorem fact1610 : ¬(T2Space (sp2)) :=
  have _h3461 : Nonempty (sp9) := condition1607
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp9)))
private theorem fact1611 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic22 _ _ fact1504 («conditional_rule.open-extension-d-space» (X := (sp9)))
private theorem fact1612 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic22 _ _ fact1506 («conditional_rule.open-extension-well-filtered» (X := (sp9)))
private theorem fact1613 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic22 _ _ fact1508 («conditional_rule.open-extension-sober» (X := (sp9)))
private theorem fact1614 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic22 _ _ fact1509 («conditional_rule.open-extension-alexandrov» (X := (sp9)))
private theorem fact1615 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic22 _ _ fact1510 («conditional_rule.open-extension-scott» (X := (sp9)))
private theorem fact1616 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic22 _ _ fact1511 («conditional_rule.open-extension-b-space» (X := (sp9)))
private theorem fact1617 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic22 _ _ fact1512 («conditional_rule.open-extension-c-space» (X := (sp9)))
private theorem fact1618 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic22 _ _ fact1513 («conditional_rule.open-extension-core-compact» (X := (sp9)))
private theorem fact1619 : CompactSpace (sp2) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp9)))
private theorem fact1620 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic22 _ _ fact1515 («conditional_rule.open-extension-locally-compact» (X := (sp9)))
private theorem fact1621 : ¬(PrespectralSpace (sp2)) :=
  propLogic22 _ _ fact1516 («conditional_rule.open-extension-compact-open-basis» (X := (sp9)))
private theorem fact1622 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic22 _ _ fact1518 («conditional_rule.open-extension-coherent» (X := (sp9)))
private theorem fact1623 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic22 _ _ fact1519 («conditional_rule.open-extension-noetherian» (X := (sp9)))
private theorem fact1624 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3490 : Nonempty (sp9) := condition1607
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1625 : ¬(Finite (sp2)) :=
  propLogic22 _ _ fact1522 («conditional_rule.open-extension-finite» (X := (sp9)))
private theorem fact1626 : Countable (sp2) :=
  propLogic25 _ _ fact1524 («conditional_rule.open-extension-countable» (X := (sp9)))
private theorem fact1627 : FirstCountableTopology (sp2) :=
  propLogic25 _ _ fact1526 («conditional_rule.open-extension-first-countable» (X := (sp9)))
private theorem fact1628 : SecondCountableTopology (sp2) :=
  propLogic25 _ _ fact1528 («conditional_rule.open-extension-second-countable» (X := (sp9)))
private theorem fact1629 : BaireSpace (sp2) :=
  propLogic25 _ _ fact1530 («conditional_rule.open-extension-baire» (X := (sp9)))
private theorem fact1630 : T0Space (sp2) :=
  propLogic25 _ _ fact1532 («conditional_rule.open-extension-t0» (X := (sp9)))
private theorem fact1631 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (sp63)) :=
  propLogic25 _ _ fact1557 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact1632 : TopologyByExample.TDSpace (sp8) :=
  propLogic70 _ _ _ Shared03.fact720 fact1631 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1633 : ¬(T1Space (sp8)) :=
  propLogic29 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1634 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic29 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1635 : ¬(T2Space (sp8)) :=
  propLogic29 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1636 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic29 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1637 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic29 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1638 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic29 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1639 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1565 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact1640 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ _ fact1639 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1641 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1566 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact1642 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic31 _ _ _ fact1641 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1643 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1567 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact1644 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic31 _ _ _ fact1643 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1645 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1568 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact1646 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic31 _ _ _ fact1645 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1647 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1569 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact1648 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic31 _ _ _ fact1647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1649 : CompactSpace (TopologyByExample.OpenExtension (sp63)) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact1650 : CompactSpace (sp8) :=
  propLogic70 _ _ _ Shared03.fact701 fact1649 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1651 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1571 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact1652 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic31 _ _ _ fact1651 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1653 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1572 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact1654 : ¬(PrespectralSpace (sp8)) :=
  propLogic31 _ _ _ fact1653 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1655 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1573 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact1656 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic31 _ _ _ fact1655 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1657 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (sp63))) :=
  propLogic22 _ _ fact1574 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact1658 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic31 _ _ _ fact1657 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1659 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic29 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1660 : ¬(Finite (sp8)) :=
  propLogic29 _ _ _ Shared03.fact712 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1661 : Countable (TopologyByExample.OpenExtension (sp63)) :=
  propLogic25 _ _ fact1577 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact1662 : Countable (sp8) :=
  propLogic70 _ _ _ Shared03.fact710 fact1661 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1663 : FirstCountableTopology (TopologyByExample.OpenExtension (sp63)) :=
  propLogic25 _ _ fact1578 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact1664 : FirstCountableTopology (sp8) :=
  propLogic70 _ _ _ Shared03.fact713 fact1663 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1665 : SecondCountableTopology (TopologyByExample.OpenExtension (sp63)) :=
  propLogic25 _ _ fact1579 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact1666 : SecondCountableTopology (sp8) :=
  propLogic70 _ _ _ Shared03.fact716 fact1665 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1667 : BaireSpace (TopologyByExample.OpenExtension (sp63)) :=
  propLogic25 _ _ fact1580 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact1668 : BaireSpace (sp8) :=
  propLogic70 _ _ _ Shared03.fact697 fact1667 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1669 : T0Space (TopologyByExample.OpenExtension (sp63)) :=
  propLogic25 _ _ fact1581 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact1670 : T0Space (sp8) :=
  propLogic70 _ _ _ Shared03.fact717 fact1669 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp63))))
private theorem fact1671 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic22 _ _ fact1533 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1672 : Nonempty (sp37) := by
  have h3588 : Nonempty TopologyByExample.MetricFan := condition1558
  let : Nonempty TopologyByExample.MetricFan := h3588
  have h3587 : Nonempty (sp37) := inferInstance
  exact h3587
private theorem fact1673 : ¬(T1Space (sp22)) :=
  have _h3589 : Nonempty (sp37) := condition1672
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact1674 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3592 : Nonempty (sp37) := condition1672
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact1675 : ¬(T2Space (sp22)) :=
  have _h3595 : Nonempty (sp37) := condition1672
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact1676 : TopologyByExample.DSpace (sp22) :=
  propLogic25 _ _ fact1537 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact1677 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic25 _ _ fact1538 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact1678 : TopologyByExample.SoberSpace (sp22) :=
  propLogic25 _ _ fact1539 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact1679 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic22 _ _ fact1540 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact1680 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic22 _ _ fact1541 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact1681 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic22 _ _ fact1542 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact1682 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic22 _ _ fact1543 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact1683 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic22 _ _ fact1544 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact1684 : CompactSpace (sp22) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact1685 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic22 _ _ fact1546 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact1686 : ¬(PrespectralSpace (sp22)) :=
  propLogic22 _ _ fact1547 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact1687 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic22 _ _ fact1548 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact1688 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic22 _ _ fact1549 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact1689 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3624 : Nonempty (sp37) := condition1672
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1690 : ¬(Finite (sp22)) :=
  propLogic22 _ _ fact1551 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact1691 : Countable (sp22) :=
  propLogic25 _ _ fact1552 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact1692 : FirstCountableTopology (sp22) :=
  propLogic25 _ _ fact1553 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact1693 : SecondCountableTopology (sp22) :=
  propLogic25 _ _ fact1554 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact1694 : BaireSpace (sp22) :=
  propLogic25 _ _ fact1555 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact1695 : T0Space (sp22) :=
  propLogic25 _ _ fact1556 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact1696 : TopologyByExample.TDSpace (sp45) :=
  propLogic25 _ _ fact1582 («conditional_rule.open-extension-t-d» (X := (sp72)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1697 : Nonempty (sp72) := by
  have h3642 : Nonempty TopologyByExample.MetricFan := condition1558
  let : Nonempty TopologyByExample.MetricFan := h3642
  have h3641 : Nonempty (sp72) := inferInstance
  exact h3641
private theorem fact1698 : ¬(T1Space (sp45)) :=
  have _h3643 : Nonempty (sp72) := condition1697
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact1699 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h3646 : Nonempty (sp72) := condition1697
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact1700 : ¬(T2Space (sp45)) :=
  have _h3649 : Nonempty (sp72) := condition1697
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact1701 : TopologyByExample.DSpace (sp45) :=
  propLogic25 _ _ fact1586 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact1702 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic25 _ _ fact1587 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact1703 : TopologyByExample.SoberSpace (sp45) :=
  propLogic25 _ _ fact1588 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact1704 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic22 _ _ fact1589 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact1705 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic22 _ _ fact1590 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact1706 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic22 _ _ fact1591 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact1707 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic22 _ _ fact1592 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact1708 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic22 _ _ fact1593 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact1709 : CompactSpace (sp45) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact1710 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic22 _ _ fact1595 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact1711 : ¬(PrespectralSpace (sp45)) :=
  propLogic22 _ _ fact1596 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact1712 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic22 _ _ fact1597 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact1713 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic22 _ _ fact1598 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact1714 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h3678 : Nonempty (sp72) := condition1697
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1715 : ¬(Finite (sp45)) :=
  propLogic22 _ _ fact1600 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact1716 : Countable (sp45) :=
  propLogic25 _ _ fact1601 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact1717 : FirstCountableTopology (sp45) :=
  propLogic25 _ _ fact1602 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact1718 : SecondCountableTopology (sp45) :=
  propLogic25 _ _ fact1603 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact1719 : BaireSpace (sp45) :=
  propLogic25 _ _ fact1604 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact1720 : T0Space (sp45) :=
  propLogic25 _ _ fact1605 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact1721 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic69 _ _ _ Shared02.fact1715 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1722 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact715 Shared02.fact1742 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1723 : TopologyByExample.BSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact696 Shared02.fact1717 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1724 : TopologyByExample.CSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact698 Shared02.fact1720 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1725 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact709 Shared02.fact1732 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1726 : CompactSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact701 Shared02.fact1726 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1727 : LocallyCompactSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact708 Shared02.fact1740 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1728 : PrespectralSpace (sp30) :=
  propLogic71 _ _ _ Shared03.fact702 Shared02.fact1730 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1729 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic69 _ _ _ Shared01.fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1730 : ¬(Finite (sp30)) :=
  propLogic68 _ _ _ Shared03.fact712 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1731 : TopologyByExample.TDSpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact970 Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1732 : ¬(T1Space (sp67)) :=
  propLogic69 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1733 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1734 : ¬(T2Space (sp67)) :=
  propLogic69 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1735 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1736 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1737 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1738 : AlexandrovDiscrete (sp67) :=
  propLogic71 _ _ _ Shared03.fact900 Shared03.fact695 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1739 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact911 Shared03.fact715 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1740 : TopologyByExample.BSpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact908 Shared03.fact696 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1741 : TopologyByExample.CSpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact909 Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1742 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact962 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1743 : CompactSpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact958 Shared03.fact701 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1744 : LocallyCompactSpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact961 Shared03.fact708 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1745 : PrespectralSpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact959 Shared03.fact702 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1746 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  propLogic68 _ _ _ Shared03.fact890 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1747 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic68 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1748 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1749 : ¬(Finite (sp67)) :=
  propLogic69 _ _ _ Shared03.fact712 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1750 : Countable (sp67) :=
  propLogic71 _ _ _ Shared03.fact916 Shared03.fact710 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1751 : FirstCountableTopology (sp67) :=
  propLogic71 _ _ _ Shared03.fact901 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1752 : SecondCountableTopology (sp67) :=
  propLogic71 _ _ _ Shared03.fact917 Shared03.fact716 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1753 : BaireSpace (sp67) :=
  propLogic71 _ _ _ Shared03.fact957 Shared03.fact697 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1754 : T0Space (sp67) :=
  propLogic71 _ _ _ Shared03.fact928 Shared03.fact717 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1755 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1756 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic69 _ _ _ fact1755 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1757 : ¬(T1Space (sp64)) :=
  propLogic29 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1758 : ¬(T1Space (sp31)) :=
  propLogic69 _ _ _ fact1757 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1759 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic29 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1760 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic69 _ _ _ fact1759 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1761 : ¬(T2Space (sp64)) :=
  propLogic29 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1762 : ¬(T2Space (sp31)) :=
  propLogic69 _ _ _ fact1761 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1763 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic31 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1764 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic69 _ _ _ fact1763 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1765 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic31 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1766 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic69 _ _ _ fact1765 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1767 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic31 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1768 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic69 _ _ _ fact1767 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1769 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic68 _ _ _ Shared02.fact841 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1770 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic68 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1771 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic68 _ _ _ Shared02.fact844 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1772 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic68 _ _ _ Shared02.fact843 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1773 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact1378 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1774 : ¬(CompactSpace (sp31)) :=
  propLogic68 _ _ _ Shared02.fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1775 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1776 : ¬(PrespectralSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact1372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1777 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact1521 Shared03.fact700 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1778 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic71 _ _ _ Shared02.fact850 fact1777 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1779 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic68 _ _ _ Shared02.fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1780 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic29 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1781 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic69 _ _ _ fact1780 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1782 : ¬(Finite (sp31)) :=
  propLogic68 _ _ _ Shared02.fact859 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1783 : Countable (sp64) :=
  propLogic70 _ _ _ Shared03.fact221 Shared03.fact710 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1784 : Countable (sp31) :=
  propLogic71 _ _ _ Shared03.fact1381 fact1783 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1785 : FirstCountableTopology (sp64) :=
  propLogic70 _ _ _ Shared03.fact434 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1786 : FirstCountableTopology (sp31) :=
  propLogic71 _ _ _ Shared03.fact1388 fact1785 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1787 : SecondCountableTopology (sp64) :=
  propLogic70 _ _ _ Shared03.fact433 Shared03.fact716 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1788 : SecondCountableTopology (sp31) :=
  propLogic71 _ _ _ Shared02.fact863 fact1787 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1789 : BaireSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact642 Shared03.fact697 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1790 : BaireSpace (sp31) :=
  propLogic71 _ _ _ Shared03.fact1365 fact1789 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1791 : T0Space (sp64) :=
  propLogic70 _ _ _ Shared03.fact261 Shared03.fact717 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1792 : T0Space (sp31) :=
  propLogic71 _ _ _ Shared03.fact1399 fact1791 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp64)))
private theorem fact1793 : TopologyByExample.TDSpace (sp68) :=
  propLogic70 _ _ _ Shared03.fact1415 Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1794 : ¬(T1Space (sp68)) :=
  propLogic31 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1795 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1796 : ¬(T2Space (sp68)) :=
  propLogic31 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1797 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1798 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1799 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1800 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic29 _ _ _ Shared02.fact841 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1801 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1802 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact844 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1803 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact843 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1804 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact1378 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1805 : ¬(CompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1806 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1807 : ¬(PrespectralSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact1372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1808 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic70 _ _ _ Shared02.fact850 Shared03.fact700 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1809 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1810 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1811 : ¬(Finite (sp68)) :=
  propLogic29 _ _ _ Shared02.fact859 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1812 : Countable (sp68) :=
  propLogic70 _ _ _ Shared03.fact1381 Shared03.fact710 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1813 : FirstCountableTopology (sp68) :=
  propLogic70 _ _ _ Shared03.fact1388 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1814 : SecondCountableTopology (sp68) :=
  propLogic70 _ _ _ Shared02.fact863 Shared03.fact716 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1815 : BaireSpace (sp68) :=
  propLogic70 _ _ _ Shared03.fact1365 Shared03.fact697 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1816 : T0Space (sp68) :=
  propLogic70 _ _ _ Shared03.fact1399 Shared03.fact717 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1817 : ¬(TopologyByExample.TDSpace (sp71)) :=
  propLogic31 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1818 : ¬(T1Space (sp71)) :=
  propLogic31 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1819 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic31 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1820 : ¬(T2Space (sp71)) :=
  propLogic31 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1821 : TopologyByExample.DSpace (sp71) :=
  propLogic70 _ _ _ Shared03.fact1409 Shared03.fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1822 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic70 _ _ _ Shared02.fact866 Shared03.fact1065 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1823 : TopologyByExample.SoberSpace (sp71) :=
  propLogic70 _ _ _ Shared03.fact1377 Shared03.fact1064 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1824 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic29 _ _ _ Shared02.fact841 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1825 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic29 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1826 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic29 _ _ _ Shared02.fact844 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1827 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic29 _ _ _ Shared02.fact843 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1828 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact1378 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1829 : ¬(CompactSpace (sp71)) :=
  propLogic29 _ _ _ Shared02.fact852 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1830 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1831 : ¬(PrespectralSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact1372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1832 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic70 _ _ _ Shared02.fact850 Shared03.fact1521 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1833 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic29 _ _ _ Shared02.fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1834 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic31 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1835 : ¬(Finite (sp71)) :=
  propLogic29 _ _ _ Shared02.fact859 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1836 : Countable (sp71) :=
  propLogic70 _ _ _ Shared03.fact1381 Shared03.fact221 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1837 : FirstCountableTopology (sp71) :=
  propLogic70 _ _ _ Shared03.fact1388 Shared03.fact434 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1838 : SecondCountableTopology (sp71) :=
  propLogic70 _ _ _ Shared02.fact863 Shared03.fact433 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1839 : BaireSpace (sp71) :=
  propLogic70 _ _ _ Shared03.fact1365 Shared00.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1840 : T0Space (sp71) :=
  propLogic70 _ _ _ Shared03.fact1399 Shared03.fact261 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1841 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic22 _ _ fact1756 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1842 : Nonempty (sp31) := by
  have h3936 : Nonempty TopologyByExample.MetricFan := condition1558
  let : Nonempty TopologyByExample.MetricFan := h3936
  have h3935 : Nonempty (sp31) := inferInstance
  exact h3935
private theorem fact1843 : ¬(T1Space (sp14)) :=
  have _h3937 : Nonempty (sp31) := condition1842
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact1844 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3940 : Nonempty (sp31) := condition1842
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact1845 : ¬(T2Space (sp14)) :=
  have _h3943 : Nonempty (sp31) := condition1842
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact1846 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic22 _ _ fact1764 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact1847 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic22 _ _ fact1766 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact1848 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic22 _ _ fact1768 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact1849 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic22 _ _ fact1769 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact1850 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic22 _ _ fact1770 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact1851 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic22 _ _ fact1771 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact1852 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic22 _ _ fact1772 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact1853 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic22 _ _ fact1773 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact1854 : CompactSpace (sp14) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact1855 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic22 _ _ fact1775 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact1856 : ¬(PrespectralSpace (sp14)) :=
  propLogic22 _ _ fact1776 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact1857 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic25 _ _ fact1778 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact1858 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic22 _ _ fact1779 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact1859 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3972 : Nonempty (sp31) := condition1842
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1860 : ¬(Finite (sp14)) :=
  propLogic22 _ _ fact1782 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact1861 : Countable (sp14) :=
  propLogic25 _ _ fact1784 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact1862 : FirstCountableTopology (sp14) :=
  propLogic25 _ _ fact1786 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact1863 : SecondCountableTopology (sp14) :=
  propLogic25 _ _ fact1788 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact1864 : BaireSpace (sp14) :=
  propLogic25 _ _ fact1790 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact1865 : T0Space (sp14) :=
  propLogic25 _ _ fact1792 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact1866 : TopologyByExample.TDSpace (sp39) :=
  propLogic25 _ _ fact1793 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1867 : Nonempty (sp68) := by
  have h3990 : Nonempty TopologyByExample.MetricFan := condition1558
  let : Nonempty TopologyByExample.MetricFan := h3990
  have h3989 : Nonempty (sp68) := inferInstance
  exact h3989
private theorem fact1868 : ¬(T1Space (sp39)) :=
  have _h3991 : Nonempty (sp68) := condition1867
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact1869 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3994 : Nonempty (sp68) := condition1867
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact1870 : ¬(T2Space (sp39)) :=
  have _h3997 : Nonempty (sp68) := condition1867
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact1871 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic22 _ _ fact1797 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact1872 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic22 _ _ fact1798 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact1873 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic22 _ _ fact1799 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact1874 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic22 _ _ fact1800 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact1875 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic22 _ _ fact1801 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact1876 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic22 _ _ fact1802 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact1877 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic22 _ _ fact1803 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact1878 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic22 _ _ fact1804 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact1879 : CompactSpace (sp39) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact1880 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic22 _ _ fact1806 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact1881 : ¬(PrespectralSpace (sp39)) :=
  propLogic22 _ _ fact1807 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact1882 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic25 _ _ fact1808 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact1883 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic22 _ _ fact1809 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact1884 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h4026 : Nonempty (sp68) := condition1867
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1885 : ¬(Finite (sp39)) :=
  propLogic22 _ _ fact1811 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact1886 : Countable (sp39) :=
  propLogic25 _ _ fact1812 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact1887 : FirstCountableTopology (sp39) :=
  propLogic25 _ _ fact1813 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact1888 : SecondCountableTopology (sp39) :=
  propLogic25 _ _ fact1814 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact1889 : BaireSpace (sp39) :=
  propLogic25 _ _ fact1815 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact1890 : T0Space (sp39) :=
  propLogic25 _ _ fact1816 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact1891 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic22 _ _ fact1817 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1892 : Nonempty (sp71) := by
  have h4044 : Nonempty TopologyByExample.MetricFan := condition1558
  let : Nonempty TopologyByExample.MetricFan := h4044
  have h4043 : Nonempty (sp71) := inferInstance
  exact h4043
private theorem fact1893 : ¬(T1Space (sp44)) :=
  have _h4045 : Nonempty (sp71) := condition1892
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact1894 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h4048 : Nonempty (sp71) := condition1892
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact1895 : ¬(T2Space (sp44)) :=
  have _h4051 : Nonempty (sp71) := condition1892
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact1896 : TopologyByExample.DSpace (sp44) :=
  propLogic25 _ _ fact1821 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact1897 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic25 _ _ fact1822 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact1898 : TopologyByExample.SoberSpace (sp44) :=
  propLogic25 _ _ fact1823 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact1899 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic22 _ _ fact1824 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact1900 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic22 _ _ fact1825 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact1901 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic22 _ _ fact1826 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact1902 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic22 _ _ fact1827 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact1903 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic22 _ _ fact1828 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact1904 : CompactSpace (sp44) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact1905 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic22 _ _ fact1830 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact1906 : ¬(PrespectralSpace (sp44)) :=
  propLogic22 _ _ fact1831 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact1907 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic25 _ _ fact1832 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact1908 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic22 _ _ fact1833 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact1909 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h4080 : Nonempty (sp71) := condition1892
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1910 : ¬(Finite (sp44)) :=
  propLogic22 _ _ fact1835 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact1911 : Countable (sp44) :=
  propLogic25 _ _ fact1836 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact1912 : FirstCountableTopology (sp44) :=
  propLogic25 _ _ fact1837 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact1913 : SecondCountableTopology (sp44) :=
  propLogic25 _ _ fact1838 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact1914 : BaireSpace (sp44) :=
  propLogic25 _ _ fact1839 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact1915 : T0Space (sp44) :=
  propLogic25 _ _ fact1840 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact1916 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1917 : ¬(T1Space (sp15)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1918 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1919 : ¬(T2Space (sp15)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1920 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic69 _ _ _ fact468 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1921 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic30 _ _ _ fact1920 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1922 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic69 _ _ _ fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1923 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic30 _ _ _ fact1922 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1924 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic69 _ _ _ fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1925 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic30 _ _ _ fact1924 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1926 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1927 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic69 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1928 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic30 _ _ _ fact1927 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1929 : TopologyByExample.BSpace (sp42) :=
  propLogic71 _ _ _ Shared03.fact1501 fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1930 : TopologyByExample.BSpace (sp15) :=
  propLogic24 _ _ _ Shared03.fact210 fact1929 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1931 : TopologyByExample.CSpace (sp42) :=
  propLogic71 _ _ _ Shared03.fact1502 fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1932 : TopologyByExample.CSpace (sp15) :=
  propLogic24 _ _ _ Shared03.fact211 fact1931 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1933 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic71 _ _ _ Shared03.fact1427 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1934 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic24 _ _ _ Shared03.fact213 fact1933 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1935 : ¬(CompactSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1936 : ¬(CompactSpace (sp15)) :=
  propLogic30 _ _ _ fact1935 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1937 : LocallyCompactSpace (sp42) :=
  propLogic71 _ _ _ Shared03.fact1426 fact540 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1938 : LocallyCompactSpace (sp15) :=
  propLogic24 _ _ _ Shared03.fact212 fact1937 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1939 : PrespectralSpace (sp42) :=
  propLogic71 _ _ _ Shared03.fact1524 fact605 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1940 : PrespectralSpace (sp15) :=
  propLogic24 _ _ _ Shared03.fact977 fact1939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1941 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic71 _ _ _ Shared03.fact1475 fact481 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1942 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic24 _ _ _ Shared03.fact1521 fact1941 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1943 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1944 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic30 _ _ _ fact1943 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1945 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1946 : ¬(Finite (sp15)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1947 : Countable (sp42) :=
  propLogic71 _ _ _ Shared03.fact1435 fact486 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1948 : Countable (sp15) :=
  propLogic24 _ _ _ Shared03.fact221 fact1947 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1949 : FirstCountableTopology (sp42) :=
  propLogic71 _ _ _ Shared03.fact1494 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1950 : FirstCountableTopology (sp15) :=
  propLogic24 _ _ _ Shared03.fact434 fact1949 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1951 : SecondCountableTopology (sp42) :=
  propLogic71 _ _ _ Shared03.fact1507 fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1952 : SecondCountableTopology (sp15) :=
  propLogic24 _ _ _ Shared03.fact433 fact1951 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1953 : BaireSpace (sp42) :=
  propLogic71 _ _ _ Shared03.fact1551 fact1444 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1954 : BaireSpace (sp15) :=
  propLogic24 _ _ _ Shared00.fact642 fact1953 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1955 : T0Space (sp42) :=
  propLogic71 _ _ _ Shared03.fact1452 fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1956 : T0Space (sp15) :=
  propLogic24 _ _ _ Shared03.fact261 fact1955 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1957 : TopologyByExample.TDSpace (sp42) :=
  propLogic71 _ _ _ Shared00.fact618 fact673 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1958 : ¬(T1Space (sp42)) :=
  propLogic68 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1959 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1960 : ¬(T2Space (sp42)) :=
  propLogic68 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1961 : AlexandrovDiscrete (sp42) :=
  propLogic71 _ _ _ Shared03.fact1425 fact682 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1962 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1963 : ¬(Finite (sp42)) :=
  propLogic68 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp73)))
private theorem fact1964 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1965 : ¬(T1Space (sp29)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1966 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1967 : ¬(T2Space (sp29)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1968 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic31 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1969 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic30 _ _ _ fact1968 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1970 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic31 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1971 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic30 _ _ _ fact1970 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1972 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic31 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1973 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic30 _ _ _ fact1972 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1974 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1975 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic70 _ _ _ Shared03.fact1504 Shared03.fact715 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1976 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic24 _ _ _ Shared02.fact1703 fact1975 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1977 : TopologyByExample.BSpace (sp66) :=
  propLogic70 _ _ _ Shared03.fact1501 Shared03.fact696 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1978 : TopologyByExample.BSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact210 fact1977 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1979 : TopologyByExample.CSpace (sp66) :=
  propLogic70 _ _ _ Shared03.fact1502 Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1980 : TopologyByExample.CSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact211 fact1979 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1981 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic70 _ _ _ Shared03.fact1427 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1982 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact213 fact1981 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1983 : ¬(CompactSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1984 : ¬(CompactSpace (sp29)) :=
  propLogic30 _ _ _ fact1983 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1985 : LocallyCompactSpace (sp66) :=
  propLogic70 _ _ _ Shared03.fact1426 Shared03.fact708 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1986 : LocallyCompactSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact212 fact1985 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1987 : PrespectralSpace (sp66) :=
  propLogic70 _ _ _ Shared03.fact1524 Shared03.fact702 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1988 : PrespectralSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact977 fact1987 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1989 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic70 _ _ _ Shared03.fact1475 Shared03.fact700 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1990 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact1521 fact1989 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1991 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1992 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic30 _ _ _ fact1991 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1993 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1994 : ¬(Finite (sp29)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1995 : Countable (sp66) :=
  propLogic70 _ _ _ Shared03.fact1435 Shared03.fact710 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1996 : Countable (sp29) :=
  propLogic24 _ _ _ Shared03.fact221 fact1995 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1997 : FirstCountableTopology (sp66) :=
  propLogic70 _ _ _ Shared03.fact1494 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1998 : FirstCountableTopology (sp29) :=
  propLogic24 _ _ _ Shared03.fact434 fact1997 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1999 : SecondCountableTopology (sp66) :=
  propLogic70 _ _ _ Shared03.fact1507 Shared03.fact716 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2000 : SecondCountableTopology (sp29) :=
  propLogic24 _ _ _ Shared03.fact433 fact1999 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact2001 : BaireSpace (sp66) :=
  propLogic70 _ _ _ Shared03.fact1551 Shared03.fact697 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2002 : BaireSpace (sp29) :=
  propLogic24 _ _ _ Shared00.fact642 fact2001 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact2003 : T0Space (sp66) :=
  propLogic70 _ _ _ Shared03.fact1452 Shared03.fact717 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2004 : T0Space (sp29) :=
  propLogic24 _ _ _ Shared03.fact261 fact2003 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact2005 : TopologyByExample.TDSpace (sp66) :=
  propLogic70 _ _ _ Shared00.fact618 Shared03.fact720 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2006 : ¬(T1Space (sp66)) :=
  propLogic29 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2007 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2008 : ¬(T2Space (sp66)) :=
  propLogic29 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2009 : AlexandrovDiscrete (sp66) :=
  propLogic70 _ _ _ Shared03.fact1425 Shared03.fact695 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2010 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2011 : ¬(Finite (sp66)) :=
  propLogic29 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2012 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic22 _ _ fact1964 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2013 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h4290 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h4290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2014 : Nonempty (sp29) := by
  have h4291 : Nonempty TopologyByExample.NatTopScottSpace := condition2013
  let : Nonempty TopologyByExample.NatTopScottSpace := h4291
  have h4289 : Nonempty (sp29) := inferInstance
  exact h4289
private theorem fact2015 : ¬(T1Space (sp10)) :=
  have _h4292 : Nonempty (sp29) := condition2014
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact2016 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h4295 : Nonempty (sp29) := condition2014
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact2017 : ¬(T2Space (sp10)) :=
  have _h4298 : Nonempty (sp29) := condition2014
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact2018 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic22 _ _ fact1969 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact2019 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic22 _ _ fact1971 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact2020 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic22 _ _ fact1973 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact2021 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic22 _ _ fact1974 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact2022 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic25 _ _ fact1976 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact2023 : TopologyByExample.BSpace (sp10) :=
  propLogic25 _ _ fact1978 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact2024 : TopologyByExample.CSpace (sp10) :=
  propLogic25 _ _ fact1980 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact2025 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic25 _ _ fact1982 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact2026 : CompactSpace (sp10) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact2027 : LocallyCompactSpace (sp10) :=
  propLogic25 _ _ fact1986 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact2028 : PrespectralSpace (sp10) :=
  propLogic25 _ _ fact1988 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact2029 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic25 _ _ fact1990 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact2030 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic22 _ _ fact1992 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact2031 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h4327 : Nonempty (sp29) := condition2014
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact2032 : ¬(Finite (sp10)) :=
  propLogic22 _ _ fact1994 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact2033 : Countable (sp10) :=
  propLogic25 _ _ fact1996 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact2034 : FirstCountableTopology (sp10) :=
  propLogic25 _ _ fact1998 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact2035 : SecondCountableTopology (sp10) :=
  propLogic25 _ _ fact2000 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact2036 : BaireSpace (sp10) :=
  propLogic25 _ _ fact2002 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact2037 : T0Space (sp10) :=
  propLogic25 _ _ fact2004 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact2038 : TopologyByExample.TDSpace (sp34) :=
  propLogic25 _ _ fact2005 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2039 : Nonempty (sp66) := by
  have h4345 : Nonempty TopologyByExample.KhalimskyLine := condition1187
  let : Nonempty TopologyByExample.KhalimskyLine := h4345
  have h4344 : Nonempty (sp66) := inferInstance
  exact h4344
private theorem fact2040 : ¬(T1Space (sp34)) :=
  have _h4346 : Nonempty (sp66) := condition2039
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact2041 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h4349 : Nonempty (sp66) := condition2039
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact2042 : ¬(T2Space (sp34)) :=
  have _h4352 : Nonempty (sp66) := condition2039
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact2043 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic22 _ _ fact1968 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact2044 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic22 _ _ fact1970 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact2045 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic22 _ _ fact1972 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact2046 : AlexandrovDiscrete (sp34) :=
  propLogic25 _ _ fact2009 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact2047 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic25 _ _ fact1975 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact2048 : TopologyByExample.BSpace (sp34) :=
  propLogic25 _ _ fact1977 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact2049 : TopologyByExample.CSpace (sp34) :=
  propLogic25 _ _ fact1979 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact2050 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic25 _ _ fact1981 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact2051 : CompactSpace (sp34) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact2052 : LocallyCompactSpace (sp34) :=
  propLogic25 _ _ fact1985 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact2053 : PrespectralSpace (sp34) :=
  propLogic25 _ _ fact1987 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact2054 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic25 _ _ fact1989 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact2055 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic22 _ _ fact1991 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact2056 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h4381 : Nonempty (sp66) := condition2039
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact2057 : ¬(Finite (sp34)) :=
  propLogic22 _ _ fact2011 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact2058 : Countable (sp34) :=
  propLogic25 _ _ fact1995 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact2059 : FirstCountableTopology (sp34) :=
  propLogic25 _ _ fact1997 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact2060 : SecondCountableTopology (sp34) :=
  propLogic25 _ _ fact1999 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact2061 : BaireSpace (sp34) :=
  propLogic25 _ _ fact2001 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact2062 : T0Space (sp34) :=
  propLogic25 _ _ fact2003 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact2063 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2064 : ¬(T1Space (sp38)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2065 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2066 : ¬(T2Space (sp38)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2067 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic69 _ _ _ fact468 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2068 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic69 _ _ _ fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2069 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic69 _ _ _ fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2070 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2071 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic69 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2072 : TopologyByExample.BSpace (sp38) :=
  propLogic71 _ _ _ Shared03.fact210 fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2073 : TopologyByExample.CSpace (sp38) :=
  propLogic71 _ _ _ Shared03.fact211 fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2074 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic71 _ _ _ Shared03.fact213 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2075 : CompactSpace (sp38) :=
  propLogic71 _ _ _ Shared03.fact200 fact634 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2076 : LocallyCompactSpace (sp38) :=
  propLogic71 _ _ _ Shared03.fact212 fact540 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2077 : PrespectralSpace (sp38) :=
  propLogic71 _ _ _ Shared03.fact977 fact605 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2078 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic71 _ _ _ Shared03.fact1521 fact481 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2079 : TopologicalSpace.NoetherianSpace (sp38) :=
  propLogic71 _ _ _ Shared03.fact193 fact717 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2080 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2081 : ¬(Finite (sp38)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2082 : Countable (sp38) :=
  propLogic71 _ _ _ Shared03.fact221 fact486 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2083 : FirstCountableTopology (sp38) :=
  propLogic71 _ _ _ Shared03.fact434 fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2084 : SecondCountableTopology (sp38) :=
  propLogic71 _ _ _ Shared03.fact433 fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2085 : BaireSpace (sp38) :=
  propLogic71 _ _ _ Shared00.fact642 fact1444 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2086 : T0Space (sp38) :=
  propLogic71 _ _ _ Shared03.fact261 fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact2087 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic29 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2088 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic70 _ _ _ Shared02.fact1703 Shared03.fact715 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2089 : TopologyByExample.BSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact210 Shared03.fact696 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2090 : TopologyByExample.CSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact211 Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2091 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact213 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2092 : CompactSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact200 Shared03.fact701 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2093 : LocallyCompactSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact212 Shared03.fact708 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2094 : PrespectralSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact977 Shared03.fact702 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2095 : TopologicalSpace.NoetherianSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact193 Shared03.fact699 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2096 : ¬(Finite (sp64)) :=
  propLogic29 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact2097 : TopologyByExample.TDSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact1416 Shared03.fact658 («conditional_rule.sum-t-d» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2098 : T1Space (sp26) :=
  propLogic70 _ _ _ Shared03.fact1418 Shared03.fact640 («conditional_rule.sum-t1» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2099 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic29 _ _ _ Shared03.fact1412 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2100 : ¬(T2Space (sp26)) :=
  propLogic29 _ _ _ Shared03.fact1419 («conditional_rule.sum-t2» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2101 : TopologyByExample.DSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact1410 Shared03.fact668 («conditional_rule.sum-d-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2102 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic29 _ _ _ Shared03.fact1420 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2103 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic29 _ _ _ Shared03.fact1414 («conditional_rule.sum-sober» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2104 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic31 _ _ _ Shared03.fact644 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2105 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact672 («conditional_rule.sum-scott» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2106 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2107 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2108 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic29 _ _ _ Shared03.fact1408 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2109 : ¬(CompactSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact661 («conditional_rule.sum-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2110 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic29 _ _ _ Shared03.fact1413 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2111 : ¬(PrespectralSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact650 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2112 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic29 _ _ _ Shared03.fact1407 («conditional_rule.sum-coherent» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2113 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact671 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2114 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact649 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2115 : ¬(Finite (sp26)) :=
  propLogic31 _ _ _ Shared03.fact669 («conditional_rule.sum-finite» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2116 : ¬(Countable (sp26)) :=
  propLogic31 _ _ _ Shared03.fact667 («conditional_rule.sum-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2117 : FirstCountableTopology (sp26) :=
  propLogic70 _ _ _ Shared03.fact1411 Shared03.fact670 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2118 : ¬(SecondCountableTopology (sp26)) :=
  propLogic31 _ _ _ Shared03.fact673 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2119 : BaireSpace (sp26) :=
  propLogic70 _ _ _ Shared03.fact1406 Shared03.fact657 («conditional_rule.sum-baire» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
private theorem fact2120 : T0Space (sp26) :=
  propLogic70 _ _ _ Shared03.fact1417 Shared03.fact674 («conditional_rule.sum-t0» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) (Y := (TopologyByExample.LongRay)))
-- 00000000000000000000000: sum(misra-e0, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact13, fact17, fact25, fact27, fact33, fact36, fact37, fact38, fact39, fact41, fact42, fact46, fact47, fact50, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact13) (dec_false fact17) (dec_false fact25) (dec_false fact27) (dec_false fact33) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact42) (dec_false fact46) (dec_false fact47) (dec_false fact50) (dec_false fact54) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact56, realises0⟩
-- 10000000000000000000000: sum(misra-e0, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact80, realises1⟩
-- 10001000000000000000000: sum(misra-e0, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact81, fact82, fact83, fact84, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (17 : Nat).testBit i.val) :=
  Core.mk_realises 17 (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact105, realises3⟩
-- 11001000000000000000000: sum(misra-e0, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (19 : Nat).testBit i.val) :=
  Core.mk_realises 19 (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (19 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact129, realises4⟩
-- 10001110000000000000000: product(misra-sparse-limit, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact133, fact136, fact137, fact138, fact140, fact143, fact145, fact149, fact151, fact154, fact155, fact161, fact165, fact166, fact168, fact169, fact171, fact176, fact180, fact183, fact185, fact187, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (113 : Nat).testBit i.val) :=
  Core.mk_realises 113 (dec_true fact133) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact140) (dec_true fact143) (dec_true fact145) (dec_false fact149) (dec_false fact151) (dec_false fact154) (dec_false fact155) (dec_false fact161) (dec_false fact165) (dec_false fact166) (dec_false fact168) (dec_false fact169) (dec_false fact171) (dec_false fact176) (dec_false fact180) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact191, realises9⟩
-- 11001110000000000000000: product(misra-sparse-limit, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact192, fact193, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (115 : Nat).testBit i.val) :=
  Core.mk_realises 115 (dec_true fact192) (dec_true fact193) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (115 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact216, realises10⟩
-- 00000000000010000000000: open-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact217, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4096 : Nat).testBit i.val) :=
  Core.mk_realises 4096 (dec_false fact217) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact242, realises14⟩
-- 00000000000000010000000: sum(misra-e0, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (32768 : Nat).testBit i.val) :=
  Core.mk_realises 32768 (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact267, realises59⟩
-- 10000000000000010000000: sum(misra-e0, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (32769 : Nat).testBit i.val) :=
  Core.mk_realises 32769 (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact291, realises60⟩
-- 10001000000000010000000: sum(misra-e0, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (32785 : Nat).testBit i.val) :=
  Core.mk_realises 32785 (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32785 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact315, realises62⟩
-- 11001000000000010000000: sum(misra-e0, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) := ⟨fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (32787 : Nat).testBit i.val) :=
  Core.mk_realises 32787 (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32787 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)), inferInstance, fact339, realises63⟩
-- 10001110000000010000000: product(misra-sparse-limit, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact340, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact340) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact365, realises69⟩
-- 11111110000000010000000: misra-sparse-limit
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (T1Space TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (T2Space TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit)) := ⟨fact132, fact131, fact141, fact130, fact139, fact142, fact144, fact148, fact150, fact153, fact152, fact160, fact164, fact159, fact167, fact356, fact170, fact175, fact179, fact182, fact184, fact186, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (TopologyByExample.MisraSparse.EnumeratedLimit) = (fun i ↦ (32895 : Nat).testBit i.val) :=
  Core.mk_realises 32895 (dec_true fact132) (dec_true fact131) (dec_true fact141) (dec_true fact130) (dec_true fact139) (dec_true fact142) (dec_true fact144) (dec_false fact148) (dec_false fact150) (dec_false fact153) (dec_false fact152) (dec_false fact160) (dec_false fact164) (dec_false fact159) (dec_false fact167) (dec_true fact356) (dec_false fact170) (dec_false fact175) (dec_false fact179) (dec_false fact182) (dec_false fact184) (dec_false fact186) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraSparse.EnumeratedLimit), inferInstance, fact172, realises72⟩
-- 00000000000010010000000: open-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact366, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (36864 : Nat).testBit i.val) :=
  Core.mk_realises 36864 (dec_false fact366) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact390, realises76⟩
-- 10001000000010010000000: open-extension(sum(misra-e0, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) := ⟨fact391, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (36881 : Nat).testBit i.val) :=
  Core.mk_realises 36881 (dec_true fact391) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36881 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))), inferInstance, fact415, realises79⟩
-- 10001110000010010000000: open-extension(misra-sparse-limit)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) := ⟨fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)) = (fun i ↦ (36977 : Nat).testBit i.val) :=
  Core.mk_realises 36977 (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_true fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)), inferInstance, fact439, realises84⟩
-- 00001000000101100001000: sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (550928 : Nat).testBit i.val) :=
  Core.mk_realises 550928 (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact463, realises158⟩
-- 00000000000000010001000: sum(johnstone-dcpo, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact464, fact465, fact466, fact467, fact469, fact470, fact471, fact472, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact482, fact483, fact484, fact485, fact487, fact488, fact489, fact490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (557056 : Nat).testBit i.val) :=
  Core.mk_realises 557056 (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact492, realises166⟩
-- 00000000000010010001000: open-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact493, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (561152 : Nat).testBit i.val) :=
  Core.mk_realises 561152 (dec_false fact493) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_true fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact518, realises182⟩
-- 00000000001101010000110: sum(real-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness393 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact519, fact522, fact524, fact526, fact527, fact529, fact531, fact532, fact533, fact534, fact536, fact538, fact539, fact541, fact542, fact543, fact544, fact546, fact548, fact549, fact551, fact553, fact554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises393 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  Core.mk_realises 3189760 (dec_false fact519) (dec_false fact522) (dec_false fact524) (dec_false fact526) (dec_false fact527) (dec_false fact529) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact536) (dec_true fact538) (dec_false fact539) (dec_true fact541) (dec_false fact542) (dec_true fact543) (dec_false fact544) (dec_false fact546) (dec_false fact548) (dec_false fact549) (dec_true fact551) (dec_true fact553) (dec_false fact554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow393 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact555, realises393⟩
-- 00000000001111010000110: open-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness401 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact556, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises401 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  Core.mk_realises 3193856 (dec_false fact556) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568) (dec_true fact569) (dec_true fact570) (dec_true fact571) (dec_false fact572) (dec_true fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_true fact578) (dec_true fact579) (dec_false fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow401 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact581, realises401⟩
-- 00000000011101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness409 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact582, fact583, fact584, fact585, fact587, fact589, fact591, fact592, fact594, fact597, fact599, fact601, fact602, fact604, fact607, fact609, fact610, fact611, fact612, fact613, fact615, fact617, fact619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises409 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  Core.mk_realises 3206656 (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_false fact592) (dec_false fact594) (dec_true fact597) (dec_true fact599) (dec_true fact601) (dec_false fact602) (dec_true fact604) (dec_true fact607) (dec_true fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact615) (dec_true fact617) (dec_false fact619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow409 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact621, realises409⟩
-- 00000000011111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness417 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises417 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  Core.mk_realises 3210752 (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_true fact632) (dec_true fact633) (dec_true fact636) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_true fact645) (dec_false fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow417 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact647, realises417⟩
-- 00000000011101110001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness474 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises474 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  Core.mk_realises 3730944 (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact668) (dec_true fact669) (dec_true fact670) (dec_false fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow474 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact672, realises474⟩
-- 10000001011101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness475 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises475 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  Core.mk_realises 3731073 (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact684) (dec_false fact685) (dec_true fact686) (dec_true fact687) (dec_true fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_true fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow475 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact700, realises475⟩
-- 00000000011111111001110: sum(nat-top-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness494 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact719, fact720, fact721, fact722, fact723, fact724, fact725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises494 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  Core.mk_realises 3800576 (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_true fact714) (dec_true fact715) (dec_true fact716) (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_false fact725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow494 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact726, realises494⟩
-- 10000001011111111001110: sum(nat-upper-alexandrov, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness495 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact674, fact727, fact728, fact729, fact586, fact588, fact590, fact683, fact593, fact596, fact598, fact600, fact635, fact603, fact606, fact608, fact718, fact730, fact731, fact667, fact614, fact616, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises495 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  Core.mk_realises 3800705 (dec_true fact674) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_true fact683) (dec_false fact593) (dec_true fact596) (dec_true fact598) (dec_true fact600) (dec_true fact635) (dec_true fact603) (dec_true fact606) (dec_true fact608) (dec_true fact718) (dec_false fact730) (dec_false fact731) (dec_true fact667) (dec_true fact614) (dec_true fact616) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow495 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact620, realises495⟩
-- 00000000111111111001110: sum(nat-top-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness496 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact1652, Shared01.fact1654, Shared01.fact1646, Shared01.fact1655, Shared01.fact1644, Shared01.fact1656, Shared01.fact1651, Shared01.fact1635, Shared01.fact1649, Shared01.fact1636, Shared01.fact1638, Shared01.fact1642, Shared01.fact1640, Shared01.fact1647, Shared01.fact1641, Shared01.fact1639, fact732, Shared01.fact1657, fact733, Shared01.fact1643, Shared01.fact1645, Shared01.fact1650, Shared01.fact1637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises496 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  Core.mk_realises 3800832 (dec_false Shared01.fact1652) (dec_false Shared01.fact1654) (dec_false Shared01.fact1646) (dec_false Shared01.fact1655) (dec_false Shared01.fact1644) (dec_false Shared01.fact1656) (dec_false Shared01.fact1651) (dec_false Shared01.fact1635) (dec_true Shared01.fact1649) (dec_true Shared01.fact1636) (dec_true Shared01.fact1638) (dec_true Shared01.fact1642) (dec_true Shared01.fact1640) (dec_true Shared01.fact1647) (dec_true Shared01.fact1641) (dec_true Shared01.fact1639) (dec_true fact732) (dec_false Shared01.fact1657) (dec_false fact733) (dec_true Shared01.fact1643) (dec_true Shared01.fact1645) (dec_true Shared01.fact1650) (dec_false Shared01.fact1637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow496 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1653, realises496⟩
-- 10000001111111111001110: nat-upper-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness497 : (TopologyByExample.TDSpace TopologyByExample.NatUpperSpace) ∧ (¬(T1Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace)) ∧ (¬(T2Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace) ∧ (CompactSpace TopologyByExample.NatUpperSpace) ∧ (LocallyCompactSpace TopologyByExample.NatUpperSpace) ∧ (PrespectralSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace)) ∧ (¬(Finite TopologyByExample.NatUpperSpace)) ∧ (Countable TopologyByExample.NatUpperSpace) ∧ (FirstCountableTopology TopologyByExample.NatUpperSpace) ∧ (SecondCountableTopology TopologyByExample.NatUpperSpace) ∧ (¬(BaireSpace TopologyByExample.NatUpperSpace)) := ⟨Shared03.fact744, Shared03.fact745, Shared03.fact739, Shared03.fact746, Shared03.fact735, Shared03.fact748, Shared03.fact742, Shared03.fact724, Shared03.fact740, Shared03.fact725, Shared03.fact727, Shared03.fact733, Shared03.fact730, Shared03.fact732, Shared03.fact731, Shared03.fact729, Shared03.fact728, Shared03.fact749, Shared03.fact736, Shared03.fact734, Shared03.fact737, Shared03.fact741, Shared03.fact726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises497 : Core.studyRow (TopologyByExample.NatUpperSpace) = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  Core.mk_realises 3800961 (dec_true Shared03.fact744) (dec_false Shared03.fact745) (dec_false Shared03.fact739) (dec_false Shared03.fact746) (dec_false Shared03.fact735) (dec_false Shared03.fact748) (dec_false Shared03.fact742) (dec_true Shared03.fact724) (dec_true Shared03.fact740) (dec_true Shared03.fact725) (dec_true Shared03.fact727) (dec_true Shared03.fact733) (dec_true Shared03.fact730) (dec_true Shared03.fact732) (dec_true Shared03.fact731) (dec_true Shared03.fact729) (dec_true Shared03.fact728) (dec_false Shared03.fact749) (dec_false Shared03.fact736) (dec_true Shared03.fact734) (dec_true Shared03.fact737) (dec_true Shared03.fact741) (dec_false Shared03.fact726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow497 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact743, realises497⟩
-- 00000000000000000000001: closed-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness499 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises499 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow499 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact757, realises499⟩
-- 10000000000000000000001: sum(misra-e0, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness500 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises500 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  Core.mk_realises 4194305 (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow500 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact782, realises500⟩
-- 10001000000000000000001: sum(misra-e0, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness502 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises502 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  Core.mk_realises 4194321 (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow502 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact806, realises502⟩
-- 11001000000000000000001: sum(misra-e0, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness503 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises503 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  Core.mk_realises 4194323 (dec_true fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow503 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact830, realises503⟩
-- 00001110000000000000001: sum(misra-e0, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness507 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact831, fact832, fact833, fact834, fact835, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises507 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194416 : Nat).testBit i.val) :=
  Core.mk_realises 4194416 (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_true fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow507 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact855, realises507⟩
-- 10001110000000000000001: product(misra-e0, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness508 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises508 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  Core.mk_realises 4194417 (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact860) (dec_true fact861) (dec_true fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow508 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact879, realises508⟩
-- 11001110000000000000001: product(misra-e0, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness509 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises509 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  Core.mk_realises 4194419 (dec_true fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_true fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_true fact902)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow509 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact903, realises509⟩
-- 00000000000010000000001: closed-extension(open-extension(sum(misra-e0, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness513 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact904, fact906, fact908, fact912, fact905, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact907, fact923, fact930, fact931, fact932, fact928, fact933, fact934⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises513 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  Core.mk_realises 4198400 (dec_false fact904) (dec_false fact906) (dec_false fact908) (dec_false fact912) (dec_false fact905) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact907) (dec_false fact923) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact928) (dec_false fact933) (dec_true fact934)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow513 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact935, realises513⟩
-- 10001110000010000000001: open-extension(product(misra-e0, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness521 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact936, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises521 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  Core.mk_realises 4198513 (dec_true fact936) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_true fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow521 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact960, realises521⟩
-- 00000000000000010000001: closed-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness578 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises578 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  Core.mk_realises 4227072 (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow578 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact984, realises578⟩
-- 10000000000000010000001: sum(misra-e0, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness579 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises579 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  Core.mk_realises 4227073 (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow579 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1008, realises579⟩
-- 10001000000000010000001: sum(misra-e0, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness581 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises581 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  Core.mk_realises 4227089 (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow581 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact1032, realises581⟩
-- 11001000000000010000001: sum(misra-e0, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness582 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) := ⟨fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises582 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  Core.mk_realises 4227091 (dec_true fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow582 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1056, realises582⟩
-- 00001110000000010000001: sum(misra-e0, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness587 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises587 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4227184 : Nat).testBit i.val) :=
  Core.mk_realises 4227184 (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_true fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow587 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1080, realises587⟩
-- 10001110000000010000001: closed-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness588 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) := ⟨fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises588 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  Core.mk_realises 4227185 (dec_true fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow588 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)), inferInstance, fact1104, realises588⟩
-- 11111110000000010000001: misra-e0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness591 : (TopologyByExample.TDSpace TopologyByExample.MisraE0) ∧ (T1Space TopologyByExample.MisraE0) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraE0) ∧ (T2Space TopologyByExample.MisraE0) ∧ (TopologyByExample.DSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraE0) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0)) ∧ (¬(CompactSpace TopologyByExample.MisraE0)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraE0)) ∧ (¬(PrespectralSpace TopologyByExample.MisraE0)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraE0) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraE0)) ∧ (¬(Finite TopologyByExample.MisraE0)) ∧ (¬(Countable TopologyByExample.MisraE0)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraE0)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraE0)) ∧ (BaireSpace TopologyByExample.MisraE0) := ⟨fact15, fact8, fact18, fact7, fact85, fact836, fact28, fact12, fact16, fact24, fact26, fact32, fact35, fact31, fact23, fact258, fact40, fact22, fact45, fact44, fact49, fact53, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises591 : Core.studyRow (TopologyByExample.MisraE0) = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  Core.mk_realises 4227199 (dec_true fact15) (dec_true fact8) (dec_true fact18) (dec_true fact7) (dec_true fact85) (dec_true fact836) (dec_true fact28) (dec_false fact12) (dec_false fact16) (dec_false fact24) (dec_false fact26) (dec_false fact32) (dec_false fact35) (dec_false fact31) (dec_false fact23) (dec_true fact258) (dec_false fact40) (dec_false fact22) (dec_false fact45) (dec_false fact44) (dec_false fact49) (dec_false fact53) (dec_true fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow591 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraE0), inferInstance, fact19, realises591⟩
-- 00000000000010010000001: closed-extension(open-extension(sum(misra-e0, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness595 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1105, fact1107, fact1109, fact1113, fact1106, fact1108, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1131, fact1132, fact1133, fact1129, fact1134, fact1135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises595 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  Core.mk_realises 4231168 (dec_false fact1105) (dec_false fact1107) (dec_false fact1109) (dec_false fact1113) (dec_false fact1106) (dec_false fact1108) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1129) (dec_false fact1134) (dec_true fact1135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow595 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1136, realises595⟩
-- 10001000000010010000001: open-extension(sum(misra-e0, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness598 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) := ⟨fact1137, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises598 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  Core.mk_realises 4231185 (dec_true fact1137) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow598 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))), inferInstance, fact1161, realises598⟩
-- 10001110000010010000001: open-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness603 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) := ⟨fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises603 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  Core.mk_realises 4231281 (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow603 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraE0)), inferInstance, fact1185, realises603⟩
-- 00001000000101100001001: closed-extension(sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness697 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1186, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises697 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  Core.mk_realises 4745232 (dec_false fact1186) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_true fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow697 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4745232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1212, realises697⟩
-- 00000000000000010001001: closed-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness703 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises703 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  Core.mk_realises 4751360 (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow703 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1236, realises703⟩
-- 11001110000000010001001: sum(metric-fan, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness711 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨Shared02.fact1674, Shared02.fact1677, Shared02.fact1672, fact1237, Shared02.fact1670, Shared02.fact1679, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, Shared02.fact1665, fact1244, fact1245, Shared02.fact1664, fact1246, fact1247, fact1248, Shared02.fact1667, fact1249, fact1250, Shared02.fact1662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises711 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  Core.mk_realises 4751475 (dec_true Shared02.fact1674) (dec_true Shared02.fact1677) (dec_false Shared02.fact1672) (dec_false fact1237) (dec_true Shared02.fact1670) (dec_true Shared02.fact1679) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false Shared02.fact1665) (dec_false fact1244) (dec_false fact1245) (dec_true Shared02.fact1664) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true Shared02.fact1667) (dec_false fact1249) (dec_false fact1250) (dec_true Shared02.fact1662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow711 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, Shared02.fact1676, realises711⟩
-- 00000000000010010001001: closed-extension(open-extension(sum(johnstone-dcpo, nat-upper-closed-extension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness716 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact1251, fact1253, fact1255, fact1259, fact1252, fact1254, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1277, fact1278, fact1279, fact1275, fact1280, fact1281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises716 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  Core.mk_realises 4755456 (dec_false fact1251) (dec_false fact1253) (dec_false fact1255) (dec_false fact1259) (dec_false fact1252) (dec_false fact1254) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_false fact1275) (dec_false fact1280) (dec_true fact1281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow716 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))), inferInstance, fact1282, realises716⟩
-- 11111110000000010100101: michael-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness884 : (TopologyByExample.TDSpace TopologyByExample.MichaelLine) ∧ (T1Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.KCSpace TopologyByExample.MichaelLine) ∧ (T2Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.DSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.MichaelLine) ∧ (¬(AlexandrovDiscrete TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(CompactSpace TopologyByExample.MichaelLine)) ∧ (¬(LocallyCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(PrespectralSpace TopologyByExample.MichaelLine)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MichaelLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine)) ∧ (ZeroDimensionalSpace TopologyByExample.MichaelLine) ∧ (¬(Finite TopologyByExample.MichaelLine)) ∧ (¬(Countable TopologyByExample.MichaelLine)) ∧ (FirstCountableTopology TopologyByExample.MichaelLine) ∧ (¬(SecondCountableTopology TopologyByExample.MichaelLine)) ∧ (BaireSpace TopologyByExample.MichaelLine) := ⟨fact1286, fact1285, fact1287, fact1284, fact1288, fact1289, fact1290, fact1293, fact1294, fact1296, fact1295, fact1297, fact1298, fact1292, fact1299, fact1300, fact1301, fact1302, fact1304, fact1306, fact1307, fact1310, fact1311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises884 : Core.studyRow (TopologyByExample.MichaelLine) = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  Core.mk_realises 5406847 (dec_true fact1286) (dec_true fact1285) (dec_true fact1287) (dec_true fact1284) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290) (dec_false fact1293) (dec_false fact1294) (dec_false fact1296) (dec_false fact1295) (dec_false fact1297) (dec_false fact1298) (dec_false fact1292) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1304) (dec_false fact1306) (dec_true fact1307) (dec_false fact1310) (dec_true fact1311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow884 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MichaelLine), inferInstance, fact1312, realises884⟩
-- 00000000000101100000111: sum(nat-top-scott, sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness927 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1313, fact1314, fact1315, fact1316, fact1318, fact1320, fact1322, fact1323, fact1327, fact1330, fact1333, fact1336, fact1338, fact1341, fact1344, fact1346, fact1348, fact1349, fact1350, fact1353, fact1355, fact1357, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises927 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  Core.mk_realises 7366656 (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1318) (dec_false fact1320) (dec_false fact1322) (dec_false fact1323) (dec_false fact1327) (dec_false fact1330) (dec_false fact1333) (dec_true fact1336) (dec_false fact1338) (dec_true fact1341) (dec_true fact1344) (dec_false fact1346) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1353) (dec_true fact1355) (dec_true fact1357) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow927 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1361, realises927⟩
-- 10000000000101100000111: sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness928 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1362, fact1363, fact1364, fact1365, fact1317, fact1319, fact1321, fact1367, fact1326, fact1329, fact1332, fact1335, fact1337, fact1340, fact1343, fact1345, fact1347, fact1368, fact1369, fact1352, fact1354, fact1356, fact1358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises928 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  Core.mk_realises 7366657 (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_false fact1367) (dec_false fact1326) (dec_false fact1329) (dec_false fact1332) (dec_true fact1335) (dec_false fact1337) (dec_true fact1340) (dec_true fact1343) (dec_false fact1345) (dec_false fact1347) (dec_false fact1368) (dec_false fact1369) (dec_false fact1352) (dec_true fact1354) (dec_true fact1356) (dec_true fact1358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow928 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1360, realises928⟩
-- 00000000000111100000111: sum(nat-top-scott, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness939 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1383, fact1384, fact1385, fact1386, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises939 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  Core.mk_realises 7370752 (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1383) (dec_true fact1384) (dec_true fact1385) (dec_false fact1386) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow939 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1395, realises939⟩
-- 10000000000111100000111: product(nat-two-tops-alexandrov, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness940 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared01.fact1175, Shared01.fact1178, Shared01.fact1166, Shared01.fact1179, Shared01.fact1162, Shared01.fact1180, Shared01.fact1173, fact1366, fact1325, fact1328, fact1331, fact1334, fact1382, fact1339, fact1342, Shared01.fact1160, fact1387, fact1396, fact1397, fact1351, Shared01.fact1165, Shared01.fact1169, Shared01.fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises940 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  Core.mk_realises 7370753 (dec_true Shared01.fact1175) (dec_false Shared01.fact1178) (dec_false Shared01.fact1166) (dec_false Shared01.fact1179) (dec_false Shared01.fact1162) (dec_false Shared01.fact1180) (dec_false Shared01.fact1173) (dec_false fact1366) (dec_false fact1325) (dec_false fact1328) (dec_false fact1331) (dec_true fact1334) (dec_true fact1382) (dec_true fact1339) (dec_true fact1342) (dec_false Shared01.fact1160) (dec_false fact1387) (dec_false fact1396) (dec_false fact1397) (dec_false fact1351) (dec_true Shared01.fact1165) (dec_true Shared01.fact1169) (dec_true Shared01.fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow940 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact1176, realises940⟩
-- 00000000001101010000111: closed-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness975 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises975 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  Core.mk_realises 7384064 (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow975 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1421, realises975⟩
-- 00000000001111010000111: sum(unit-interval-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness987 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises987 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  Core.mk_realises 7388160 (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434) (dec_true fact1435) (dec_false fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_true fact1442) (dec_true fact1443) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow987 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1446, realises987⟩
-- 00000000011101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness998 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1448, fact1449, fact1450, fact1451, fact1453, fact1455, fact1457, fact1459, fact1461, fact1463, fact1465, fact1467, fact1468, fact1470, fact1472, fact1474, fact1475, fact1476, fact1477, fact1479, fact1481, fact1483, fact1485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises998 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  Core.mk_realises 7400960 (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1453) (dec_false fact1455) (dec_false fact1457) (dec_false fact1459) (dec_false fact1461) (dec_true fact1463) (dec_true fact1465) (dec_true fact1467) (dec_false fact1468) (dec_true fact1470) (dec_true fact1472) (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1479) (dec_true fact1481) (dec_true fact1483) (dec_true fact1485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow998 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1487, realises998⟩
-- 00000000011111110000111: sum(power-nat-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1009 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1447, fact1488, fact1489, fact1490, fact1452, fact1454, fact1456, fact1458, fact1460, fact1462, fact1464, fact1466, fact1491, fact1469, fact1471, fact1473, fact1492, fact1493, fact1494, fact1478, fact1480, fact1482, fact1484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1009 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  Core.mk_realises 7405056 (dec_false fact1447) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1452) (dec_false fact1454) (dec_false fact1456) (dec_false fact1458) (dec_false fact1460) (dec_true fact1462) (dec_true fact1464) (dec_true fact1466) (dec_true fact1491) (dec_true fact1469) (dec_true fact1471) (dec_true fact1473) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1478) (dec_true fact1480) (dec_true fact1482) (dec_true fact1484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1009 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1486, realises1009⟩
-- 00000000000000000001111: sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1015 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1496, fact1498, fact1500, fact1502, fact1504, fact1506, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1518, fact1519, fact1521, fact1522, fact1524, fact1526, fact1528, fact1530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1015 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  Core.mk_realises 7864320 (dec_false fact1496) (dec_false fact1498) (dec_false fact1500) (dec_false fact1502) (dec_false fact1504) (dec_false fact1506) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1518) (dec_false fact1519) (dec_false fact1521) (dec_false fact1522) (dec_true fact1524) (dec_true fact1526) (dec_true fact1528) (dec_true fact1530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1015 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1532, realises1015⟩
-- 00001110000000000001111: sum(metric-fan, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1019 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1019 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  Core.mk_realises 7864432 (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_true fact1553) (dec_true fact1554) (dec_true fact1555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1019 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1556, realises1019⟩
-- 10001110000000000001111: product(metric-fan, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1020 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1557, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1020 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  Core.mk_realises 7864433 (dec_true fact1557) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1020 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1581, realises1020⟩
-- 11001110000000000001111: sum(metric-fan, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1021 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1021 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  Core.mk_realises 7864435 (dec_true fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_true fact1602) (dec_true fact1603) (dec_true fact1604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1021 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1605, realises1021⟩
-- 00000000000010000001111: open-extension(sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1022 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1606, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1022 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  Core.mk_realises 7868416 (dec_false fact1606) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1022 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1630, realises1022⟩
-- 10000000000010000001111: sum(nat-two-tops-alexandrov, open-extension(product(metric-fan, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1023 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1640, fact1642, fact1644, fact1646, fact1648, fact1650, fact1652, fact1654, fact1656, fact1658, fact1659, fact1660, fact1662, fact1664, fact1666, fact1668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1023 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  Core.mk_realises 7868417 (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1640) (dec_false fact1642) (dec_false fact1644) (dec_false fact1646) (dec_false fact1648) (dec_true fact1650) (dec_false fact1652) (dec_false fact1654) (dec_false fact1656) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_true fact1662) (dec_true fact1664) (dec_true fact1666) (dec_true fact1668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1023 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1670, realises1023⟩
-- 00001110000010000001111: open-extension(sum(metric-fan, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1026 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1671, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1026 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  Core.mk_realises 7868528 (dec_false fact1671) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_true fact1694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1026 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1695, realises1026⟩
-- 10001110000010000001111: open-extension(sum(metric-fan, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1027 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1696, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1027 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  Core.mk_realises 7868529 (dec_true fact1696) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_true fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1027 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1720, realises1027⟩
-- 00000000111111100001111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1054 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1495, fact1497, fact1499, fact1501, fact1503, fact1505, fact1507, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1517, fact1729, fact1520, fact1730, fact1523, fact1525, fact1527, fact1529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1054 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  Core.mk_realises 7896832 (dec_false fact1495) (dec_false fact1497) (dec_false fact1499) (dec_false fact1501) (dec_false fact1503) (dec_false fact1505) (dec_false fact1507) (dec_false fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_false fact1517) (dec_false fact1729) (dec_false fact1520) (dec_false fact1730) (dec_true fact1523) (dec_true fact1525) (dec_true fact1527) (dec_true fact1529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1054 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1531, realises1054⟩
-- 10000001111111100001111: sum(poset-two-zeros, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1056 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1056 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  Core.mk_realises 7896961 (dec_true fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740) (dec_true fact1741) (dec_true fact1742) (dec_true fact1743) (dec_true fact1744) (dec_true fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_true fact1750) (dec_true fact1751) (dec_true fact1752) (dec_true fact1753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1056 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1754, realises1056⟩
-- 00000000000000010001111: sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1058 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1756, fact1758, fact1760, fact1762, fact1764, fact1766, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1778, fact1779, fact1781, fact1782, fact1784, fact1786, fact1788, fact1790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1058 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  Core.mk_realises 7897088 (dec_false fact1756) (dec_false fact1758) (dec_false fact1760) (dec_false fact1762) (dec_false fact1764) (dec_false fact1766) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_true fact1778) (dec_false fact1779) (dec_false fact1781) (dec_false fact1782) (dec_true fact1784) (dec_true fact1786) (dec_true fact1788) (dec_true fact1790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1058 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1792, realises1058⟩
-- 10000000000000010001111: sum(metric-fan, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1059 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1059 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  Core.mk_realises 7897089 (dec_true fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_true fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_true fact1812) (dec_true fact1813) (dec_true fact1814) (dec_true fact1815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1059 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1816, realises1059⟩
-- 00001110000000010001111: sum(metric-fan, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1062 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1062 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  Core.mk_realises 7897200 (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_true fact1821) (dec_true fact1822) (dec_true fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_true fact1832) (dec_false fact1833) (dec_false fact1834) (dec_false fact1835) (dec_true fact1836) (dec_true fact1837) (dec_true fact1838) (dec_true fact1839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1062 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1840, realises1062⟩
-- 00000000000010010001111: open-extension(sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1065 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1841, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1065 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  Core.mk_realises 7901184 (dec_false fact1841) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false fact1853) (dec_true fact1854) (dec_false fact1855) (dec_false fact1856) (dec_true fact1857) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_true fact1861) (dec_true fact1862) (dec_true fact1863) (dec_true fact1864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1065 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1865, realises1065⟩
-- 10000000000010010001111: open-extension(sum(metric-fan, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1066 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1866, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1066 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  Core.mk_realises 7901185 (dec_true fact1866) (dec_false fact1868) (dec_false fact1869) (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_false fact1877) (dec_false fact1878) (dec_true fact1879) (dec_false fact1880) (dec_false fact1881) (dec_true fact1882) (dec_false fact1883) (dec_false fact1884) (dec_false fact1885) (dec_true fact1886) (dec_true fact1887) (dec_true fact1888) (dec_true fact1889)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1066 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1890, realises1066⟩
-- 00001110000010010001111: open-extension(sum(metric-fan, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1069 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1891, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1069 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  Core.mk_realises 7901296 (dec_false fact1891) (dec_false fact1893) (dec_false fact1894) (dec_false fact1895) (dec_true fact1896) (dec_true fact1897) (dec_true fact1898) (dec_false fact1899) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_true fact1904) (dec_false fact1905) (dec_false fact1906) (dec_true fact1907) (dec_false fact1908) (dec_false fact1909) (dec_false fact1910) (dec_true fact1911) (dec_true fact1912) (dec_true fact1913) (dec_true fact1914)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1069 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1915, realises1069⟩
-- 00000000011101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1079 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1916, fact1917, fact1918, fact1919, fact1921, fact1923, fact1925, fact1926, fact1928, fact1930, fact1932, fact1934, fact1936, fact1938, fact1940, fact1942, fact1944, fact1945, fact1946, fact1948, fact1950, fact1952, fact1954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1079 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  Core.mk_realises 7925248 (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_false fact1919) (dec_false fact1921) (dec_false fact1923) (dec_false fact1925) (dec_false fact1926) (dec_false fact1928) (dec_true fact1930) (dec_true fact1932) (dec_true fact1934) (dec_false fact1936) (dec_true fact1938) (dec_true fact1940) (dec_true fact1942) (dec_false fact1944) (dec_false fact1945) (dec_false fact1946) (dec_true fact1948) (dec_true fact1950) (dec_true fact1952) (dec_true fact1954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1079 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1956, realises1079⟩
-- 10000001011101110001111: sum(khalimsky-line, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1080 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1957, fact1958, fact1959, fact1960, fact1920, fact1922, fact1924, fact1961, fact1927, fact1929, fact1931, fact1933, fact1935, fact1937, fact1939, fact1941, fact1943, fact1962, fact1963, fact1947, fact1949, fact1951, fact1953⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1080 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  Core.mk_realises 7925377 (dec_true fact1957) (dec_false fact1958) (dec_false fact1959) (dec_false fact1960) (dec_false fact1920) (dec_false fact1922) (dec_false fact1924) (dec_true fact1961) (dec_false fact1927) (dec_true fact1929) (dec_true fact1931) (dec_true fact1933) (dec_false fact1935) (dec_true fact1937) (dec_true fact1939) (dec_true fact1941) (dec_false fact1943) (dec_false fact1962) (dec_false fact1963) (dec_true fact1947) (dec_true fact1949) (dec_true fact1951) (dec_true fact1953)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1080 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1955, realises1080⟩
-- 00000000111101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1081 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1964, fact1965, fact1966, fact1967, fact1969, fact1971, fact1973, fact1974, fact1976, fact1978, fact1980, fact1982, fact1984, fact1986, fact1988, fact1990, fact1992, fact1993, fact1994, fact1996, fact1998, fact2000, fact2002⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1081 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  Core.mk_realises 7925504 (dec_false fact1964) (dec_false fact1965) (dec_false fact1966) (dec_false fact1967) (dec_false fact1969) (dec_false fact1971) (dec_false fact1973) (dec_false fact1974) (dec_true fact1976) (dec_true fact1978) (dec_true fact1980) (dec_true fact1982) (dec_false fact1984) (dec_true fact1986) (dec_true fact1988) (dec_true fact1990) (dec_false fact1992) (dec_false fact1993) (dec_false fact1994) (dec_true fact1996) (dec_true fact1998) (dec_true fact2000) (dec_true fact2002)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1081 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact2004, realises1081⟩
-- 10000001111101110001111: sum(khalimsky-line, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1083 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact2005, fact2006, fact2007, fact2008, fact1968, fact1970, fact1972, fact2009, fact1975, fact1977, fact1979, fact1981, fact1983, fact1985, fact1987, fact1989, fact1991, fact2010, fact2011, fact1995, fact1997, fact1999, fact2001⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1083 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  Core.mk_realises 7925633 (dec_true fact2005) (dec_false fact2006) (dec_false fact2007) (dec_false fact2008) (dec_false fact1968) (dec_false fact1970) (dec_false fact1972) (dec_true fact2009) (dec_true fact1975) (dec_true fact1977) (dec_true fact1979) (dec_true fact1981) (dec_false fact1983) (dec_true fact1985) (dec_true fact1987) (dec_true fact1989) (dec_false fact1991) (dec_false fact2010) (dec_false fact2011) (dec_true fact1995) (dec_true fact1997) (dec_true fact1999) (dec_true fact2001)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1083 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact2003, realises1083⟩
-- 00000000111111110001111: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1095 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact2012, fact2015, fact2016, fact2017, fact2018, fact2019, fact2020, fact2021, fact2022, fact2023, fact2024, fact2025, fact2026, fact2027, fact2028, fact2029, fact2030, fact2031, fact2032, fact2033, fact2034, fact2035, fact2036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1095 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  Core.mk_realises 7929600 (dec_false fact2012) (dec_false fact2015) (dec_false fact2016) (dec_false fact2017) (dec_false fact2018) (dec_false fact2019) (dec_false fact2020) (dec_false fact2021) (dec_true fact2022) (dec_true fact2023) (dec_true fact2024) (dec_true fact2025) (dec_true fact2026) (dec_true fact2027) (dec_true fact2028) (dec_true fact2029) (dec_false fact2030) (dec_false fact2031) (dec_false fact2032) (dec_true fact2033) (dec_true fact2034) (dec_true fact2035) (dec_true fact2036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1095 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact2037, realises1095⟩
-- 10000001111111110001111: open-extension(sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1097 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact2038, fact2040, fact2041, fact2042, fact2043, fact2044, fact2045, fact2046, fact2047, fact2048, fact2049, fact2050, fact2051, fact2052, fact2053, fact2054, fact2055, fact2056, fact2057, fact2058, fact2059, fact2060, fact2061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1097 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  Core.mk_realises 7929729 (dec_true fact2038) (dec_false fact2040) (dec_false fact2041) (dec_false fact2042) (dec_false fact2043) (dec_false fact2044) (dec_false fact2045) (dec_true fact2046) (dec_true fact2047) (dec_true fact2048) (dec_true fact2049) (dec_true fact2050) (dec_true fact2051) (dec_true fact2052) (dec_true fact2053) (dec_true fact2054) (dec_false fact2055) (dec_false fact2056) (dec_false fact2057) (dec_true fact2058) (dec_true fact2059) (dec_true fact2060) (dec_true fact2061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1097 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact2062, realises1097⟩
-- 00000000011111111001111: sum(nat-top-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact2063, fact2064, fact2065, fact2066, fact2067, fact2068, fact2069, fact2070, fact2071, fact2072, fact2073, fact2074, fact2075, fact2076, fact2077, fact2078, fact2079, fact2080, fact2081, fact2082, fact2083, fact2084, fact2085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1106 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  Core.mk_realises 7994880 (dec_false fact2063) (dec_false fact2064) (dec_false fact2065) (dec_false fact2066) (dec_false fact2067) (dec_false fact2068) (dec_false fact2069) (dec_false fact2070) (dec_false fact2071) (dec_true fact2072) (dec_true fact2073) (dec_true fact2074) (dec_true fact2075) (dec_true fact2076) (dec_true fact2077) (dec_true fact2078) (dec_true fact2079) (dec_false fact2080) (dec_false fact2081) (dec_true fact2082) (dec_true fact2083) (dec_true fact2084) (dec_true fact2085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact2086, realises1106⟩
-- 10000001011111111001111: nat-upper-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1107 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (Countable (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) := ⟨fact673, fact521, fact523, fact525, fact468, fact528, fact530, fact682, fact473, fact595, fact535, fact537, fact634, fact540, fact605, fact481, fact717, fact545, fact547, fact486, fact550, fact552, fact1444⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1107 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  Core.mk_realises 7995009 (dec_true fact673) (dec_false fact521) (dec_false fact523) (dec_false fact525) (dec_false fact468) (dec_false fact528) (dec_false fact530) (dec_true fact682) (dec_false fact473) (dec_true fact595) (dec_true fact535) (dec_true fact537) (dec_true fact634) (dec_true fact540) (dec_true fact605) (dec_true fact481) (dec_true fact717) (dec_false fact545) (dec_false fact547) (dec_true fact486) (dec_true fact550) (dec_true fact552) (dec_true fact1444)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace), inferInstance, fact491, realises1107⟩
-- 00000000111111111001111: sum(nat-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1755, fact1757, fact1759, fact1761, fact1763, fact1765, fact1767, fact2087, fact2088, fact2089, fact2090, fact2091, fact2092, fact2093, fact2094, fact1777, fact2095, fact1780, fact2096, fact1783, fact1785, fact1787, fact1789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1108 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  Core.mk_realises 7995136 (dec_false fact1755) (dec_false fact1757) (dec_false fact1759) (dec_false fact1761) (dec_false fact1763) (dec_false fact1765) (dec_false fact1767) (dec_false fact2087) (dec_true fact2088) (dec_true fact2089) (dec_true fact2090) (dec_true fact2091) (dec_true fact2092) (dec_true fact2093) (dec_true fact2094) (dec_true fact1777) (dec_true fact2095) (dec_false fact1780) (dec_false fact2096) (dec_true fact1783) (dec_true fact1785) (dec_true fact1787) (dec_true fact1789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1791, realises1108⟩
-- 00001110111111111001111: nat-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1109 : (¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T1Space TopologyByExample.NatTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T2Space TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace) ∧ (CompactSpace TopologyByExample.NatTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTopScottSpace) ∧ (PrespectralSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(Finite TopologyByExample.NatTopScottSpace)) ∧ (Countable TopologyByExample.NatTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.NatTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.NatTopScottSpace) ∧ (BaireSpace TopologyByExample.NatTopScottSpace) := ⟨Shared03.fact255, Shared03.fact990, Shared01.fact1299, Shared01.fact1311, Shared03.fact424, Shared03.fact1065, Shared03.fact1064, Shared03.fact1057, Shared02.fact1703, Shared03.fact210, Shared03.fact211, Shared03.fact213, Shared03.fact200, Shared03.fact212, Shared03.fact977, Shared03.fact1521, Shared03.fact193, Shared01.fact1317, Shared02.fact357, Shared03.fact221, Shared03.fact434, Shared03.fact433, Shared00.fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1109 : Core.studyRow (TopologyByExample.NatTopScottSpace) = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  Core.mk_realises 7995248 (dec_false Shared03.fact255) (dec_false Shared03.fact990) (dec_false Shared01.fact1299) (dec_false Shared01.fact1311) (dec_true Shared03.fact424) (dec_true Shared03.fact1065) (dec_true Shared03.fact1064) (dec_false Shared03.fact1057) (dec_true Shared02.fact1703) (dec_true Shared03.fact210) (dec_true Shared03.fact211) (dec_true Shared03.fact213) (dec_true Shared03.fact200) (dec_true Shared03.fact212) (dec_true Shared03.fact977) (dec_true Shared03.fact1521) (dec_true Shared03.fact193) (dec_false Shared01.fact1317) (dec_false Shared02.fact357) (dec_true Shared03.fact221) (dec_true Shared03.fact434) (dec_true Shared03.fact433) (dec_true Shared00.fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTopScottSpace), inferInstance, Shared03.fact261, realises1109⟩
-- 10000001111111111001111: nat-two-tops-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1110 : (TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(T1Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(T2Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (CompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(Finite TopologyByExample.NatTwoTopsAlexSpace)) ∧ (Countable TopologyByExample.NatTwoTopsAlexSpace) ∧ (FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (BaireSpace TopologyByExample.NatTwoTopsAlexSpace) := ⟨Shared03.fact720, Shared03.fact721, Shared03.fact714, Shared03.fact722, Shared03.fact711, Shared03.fact718, Shared03.fact719, Shared03.fact695, Shared03.fact715, Shared03.fact696, Shared03.fact698, Shared03.fact709, Shared03.fact701, Shared03.fact708, Shared03.fact702, Shared03.fact700, Shared03.fact699, Shared03.fact723, Shared03.fact712, Shared03.fact710, Shared03.fact713, Shared03.fact716, Shared03.fact697⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1110 : Core.studyRow (TopologyByExample.NatTwoTopsAlexSpace) = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  Core.mk_realises 7995265 (dec_true Shared03.fact720) (dec_false Shared03.fact721) (dec_false Shared03.fact714) (dec_false Shared03.fact722) (dec_false Shared03.fact711) (dec_false Shared03.fact718) (dec_false Shared03.fact719) (dec_true Shared03.fact695) (dec_true Shared03.fact715) (dec_true Shared03.fact696) (dec_true Shared03.fact698) (dec_true Shared03.fact709) (dec_true Shared03.fact701) (dec_true Shared03.fact708) (dec_true Shared03.fact702) (dec_true Shared03.fact700) (dec_true Shared03.fact699) (dec_false Shared03.fact723) (dec_false Shared03.fact712) (dec_true Shared03.fact710) (dec_true Shared03.fact713) (dec_true Shared03.fact716) (dec_true Shared03.fact697)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTwoTopsAlexSpace), inferInstance, Shared03.fact717, realises1110⟩
-- 11001000000000000000101: sum(sum(alexandroff-duplicate(cofinite-naturals), metric-fan), long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1243 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) ∧ (T1Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(CompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay))) := ⟨fact2097, fact2098, fact2099, fact2100, fact2101, fact2102, fact2103, fact2104, fact2105, fact2106, fact2107, fact2108, fact2109, fact2110, fact2111, fact2112, fact2113, fact2114, fact2115, fact2116, fact2117, fact2118, fact2119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1243 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)) = (fun i ↦ (5242899 : Nat).testBit i.val) :=
  Core.mk_realises 5242899 (dec_true fact2097) (dec_true fact2098) (dec_false fact2099) (dec_false fact2100) (dec_true fact2101) (dec_false fact2102) (dec_false fact2103) (dec_false fact2104) (dec_false fact2105) (dec_false fact2106) (dec_false fact2107) (dec_false fact2108) (dec_false fact2109) (dec_false fact2110) (dec_false fact2111) (dec_false fact2112) (dec_false fact2113) (dec_false fact2114) (dec_false fact2115) (dec_false fact2116) (dec_true fact2117) (dec_false fact2118) (dec_true fact2119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242899 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.LongRay)), inferInstance, fact2120, realises1243⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
