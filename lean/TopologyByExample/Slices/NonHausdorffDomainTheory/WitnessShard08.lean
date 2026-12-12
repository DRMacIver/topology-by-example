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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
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
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
private noncomputable abbrev sp0 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp2 := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp8 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp9 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp10 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp18 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp20 := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp27 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp29 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp31 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp34 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp35 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp36 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp37 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp38 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp39 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp42 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp43 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp44 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp45 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp46 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp47 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp52 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp56 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp57 := (TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp58 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp59 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp60 := (TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp62 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)
private noncomputable abbrev sp65 := (CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp66 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp32) :=
  propLogic23 _ _ _ Shared00.fact329 Shared01.fact612 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp32)) :=
  propLogic17 _ _ _ Shared01.fact615 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact602 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp32)) :=
  propLogic17 _ _ _ Shared01.fact620 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp32) :=
  propLogic23 _ _ _ Shared03.fact655 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact621 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact610 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic22 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic22 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic22 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic22 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic23 _ _ _ Shared03.fact653 Shared01.fact591 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp32)) :=
  propLogic22 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : LocallyCompactSpace (sp32) :=
  propLogic23 _ _ _ Shared03.fact650 Shared01.fact603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : PrespectralSpace (sp32) :=
  propLogic23 _ _ _ Shared03.fact651 Shared01.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact586 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic22 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact624 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp32)) :=
  propLogic22 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : ¬(Countable (sp32)) :=
  propLogic22 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp32)) :=
  propLogic17 _ _ _ Shared01.fact599 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp32)) :=
  propLogic22 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact584 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp32) :=
  propLogic23 _ _ _ Shared03.fact659 Shared01.fact614 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp27) :=
  propLogic24 _ _ _ Shared00.fact329 Shared03.fact416 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp27) :=
  propLogic24 _ _ _ Shared03.fact645 Shared03.fact418 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic18 _ _ _ Shared03.fact413 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp27)) :=
  propLogic18 _ _ _ Shared03.fact419 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact655 Shared03.fact411 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic18 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic18 _ _ _ Shared03.fact415 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact653 Shared03.fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : ¬(CompactSpace (sp27)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : LocallyCompactSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact650 Shared03.fact414 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : PrespectralSpace (sp27) :=
  propLogic24 _ _ _ Shared03.fact651 Shared03.fact407 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic18 _ _ _ Shared03.fact405 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic18 _ _ _ Shared03.fact421 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp27)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp27)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp27)) :=
  propLogic18 _ _ _ Shared03.fact412 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp27)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp27)) :=
  propLogic18 _ _ _ Shared03.fact404 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp27) :=
  propLogic24 _ _ _ Shared03.fact659 Shared03.fact417 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp51) :=
  propLogic24 _ _ _ Shared00.fact329 Shared03.fact626 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact49 : ¬(T1Space (sp51)) :=
  propLogic18 _ _ _ Shared03.fact629 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic18 _ _ _ Shared03.fact619 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact51 : ¬(T2Space (sp51)) :=
  propLogic18 _ _ _ Shared03.fact631 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic18 _ _ _ Shared03.fact613 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic18 _ _ _ Shared03.fact632 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic18 _ _ _ Shared03.fact625 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact653 Shared03.fact608 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(CompactSpace (sp51)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : LocallyCompactSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact650 Shared03.fact620 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : PrespectralSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact651 Shared03.fact605 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic24 _ _ _ Shared00.fact335 Shared03.fact601 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic18 _ _ _ Shared03.fact635 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(Finite (sp51)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(Countable (sp51)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(FirstCountableTopology (sp51)) :=
  propLogic18 _ _ _ Shared03.fact617 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(SecondCountableTopology (sp51)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(BaireSpace (sp51)) :=
  propLogic18 _ _ _ Shared03.fact597 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : T0Space (sp51) :=
  propLogic24 _ _ _ Shared03.fact659 Shared03.fact628 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : TopologyByExample.TDSpace (sp34) :=
  propLogic66 _ _ _ Shared00.fact329 Shared00.fact434 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact73 : ¬(T1Space (sp34)) :=
  propLogic26 _ _ _ Shared00.fact436 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic26 _ _ _ Shared00.fact428 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact75 : ¬(T2Space (sp34)) :=
  propLogic26 _ _ _ Shared00.fact437 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact76 : TopologyByExample.DSpace (sp34) :=
  propLogic66 _ _ _ Shared03.fact655 Shared00.fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact77 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic26 _ _ _ Shared00.fact438 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic26 _ _ _ Shared00.fact432 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact79 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic16 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic16 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic16 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic16 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact83 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic66 _ _ _ Shared03.fact653 Shared00.fact421 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact84 : ¬(CompactSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact85 : LocallyCompactSpace (sp34) :=
  propLogic66 _ _ _ Shared03.fact650 Shared00.fact429 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact86 : PrespectralSpace (sp34) :=
  propLogic66 _ _ _ Shared03.fact651 Shared00.fact420 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact87 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic66 _ _ _ Shared00.fact335 Shared00.fact419 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic16 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic26 _ _ _ Shared00.fact439 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact90 : ¬(Finite (sp34)) :=
  propLogic16 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact91 : ¬(Countable (sp34)) :=
  propLogic16 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact92 : ¬(FirstCountableTopology (sp34)) :=
  propLogic26 _ _ _ Shared00.fact427 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact93 : ¬(SecondCountableTopology (sp34)) :=
  propLogic16 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact94 : ¬(BaireSpace (sp34)) :=
  propLogic26 _ _ _ Shared00.fact415 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact95 : T0Space (sp34) :=
  propLogic66 _ _ _ Shared03.fact659 Shared00.fact435 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact96 : TopologyByExample.TDSpace (sp58) :=
  propLogic23 _ _ _ Shared00.fact329 Shared03.fact21 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : T1Space (sp58) :=
  propLogic23 _ _ _ Shared03.fact645 Shared03.fact12 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact99 : ¬(T2Space (sp58)) :=
  propLogic17 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : TopologyByExample.DSpace (sp58) :=
  propLogic23 _ _ _ Shared03.fact655 Shared03.fact13 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic17 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact107 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic23 _ _ _ Shared03.fact653 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(CompactSpace (sp58)) :=
  propLogic22 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact109 : LocallyCompactSpace (sp58) :=
  propLogic23 _ _ _ Shared03.fact650 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : PrespectralSpace (sp58) :=
  propLogic23 _ _ _ Shared03.fact651 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic23 _ _ _ Shared00.fact335 Shared03.fact6 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic22 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : ¬(Finite (sp58)) :=
  propLogic17 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : ¬(Countable (sp58)) :=
  propLogic22 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : ¬(FirstCountableTopology (sp58)) :=
  propLogic17 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(SecondCountableTopology (sp58)) :=
  propLogic17 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : ¬(BaireSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : T0Space (sp58) :=
  propLogic23 _ _ _ Shared03.fact659 Shared03.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact135 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact121 : ¬(T1Space (sp38)) :=
  propLogic22 _ _ _ Shared02.fact83 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact122 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact77 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact123 : ¬(T2Space (sp38)) :=
  propLogic22 _ _ _ Shared02.fact84 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact124 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic88 _ _ Shared03.fact277 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact125 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact126 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact132 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact127 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact133 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact128 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic22 _ _ _ Shared03.fact102 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact129 : ¬(TopologyByExample.ScottTopologySpace (sp63)) := TopologyByExample.natUpperClosedExt_not_scottTopologySpace
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact106 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact134 : ¬(CompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact135 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact116 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact136 : ¬(PrespectralSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact137 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic49 _ _ Shared03.fact271 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact138 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic23 _ _ _ Shared03.fact111 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic22 _ _ _ Shared03.fact126 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact86 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact141 : ¬(Finite (sp38)) :=
  propLogic22 _ _ _ Shared03.fact120 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact142 : Countable (sp63) :=
  propLogic49 _ _ Shared03.fact276 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact143 : Countable (sp38) :=
  propLogic23 _ _ _ Shared03.fact104 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact144 : ¬(FirstCountableTopology (sp38)) :=
  propLogic22 _ _ _ Shared03.fact101 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact145 : ¬(SecondCountableTopology (sp38)) :=
  propLogic22 _ _ _ Shared03.fact105 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact146 : ¬(BaireSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact68 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact147 : T0Space (sp63) :=
  propLogic49 _ _ Shared03.fact283 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact148 : T0Space (sp38) :=
  propLogic23 _ _ _ Shared03.fact137 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp63)))
private theorem fact149 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic19 _ _ fact120 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h301 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition151 : Nonempty (sp38) := by
  have h302 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h302
  have h300 : Nonempty (sp38) := inferInstance
  exact h300
private theorem fact152 : ¬(T1Space (sp15)) :=
  have _h303 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact153 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h306 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact154 : ¬(T2Space (sp15)) :=
  have _h309 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact155 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic19 _ _ fact125 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact156 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic19 _ _ fact126 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact157 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic19 _ _ fact127 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact158 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic19 _ _ fact128 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact159 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic19 _ _ fact130 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact160 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic19 _ _ fact131 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact161 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic19 _ _ fact132 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact162 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic19 _ _ fact133 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact163 : CompactSpace (sp15) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact164 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic19 _ _ fact135 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact165 : ¬(PrespectralSpace (sp15)) :=
  propLogic19 _ _ fact136 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact166 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic25 _ _ fact138 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic19 _ _ fact139 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact168 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h338 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact169 : ¬(Finite (sp15)) :=
  propLogic19 _ _ fact141 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact170 : Countable (sp15) :=
  propLogic25 _ _ fact143 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact171 : ¬(FirstCountableTopology (sp15)) :=
  propLogic19 _ _ fact144 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact172 : ¬(SecondCountableTopology (sp15)) :=
  propLogic19 _ _ fact145 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact173 : ¬(BaireSpace (sp15)) :=
  propLogic19 _ _ fact146 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact174 : T0Space (sp15) :=
  propLogic25 _ _ fact148 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact175 : TopologyByExample.TDSpace (sp37) :=
  propLogic24 _ _ _ Shared00.fact329 Shared02.fact331 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(T1Space (sp37)) :=
  propLogic18 _ _ _ Shared02.fact335 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact316 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(T2Space (sp37)) :=
  propLogic18 _ _ _ Shared02.fact337 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact308 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact338 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact328 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact185 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact186 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact653 Shared02.fact304 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact187 : ¬(CompactSpace (sp37)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact188 : LocallyCompactSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact650 Shared02.fact317 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact189 : PrespectralSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact651 Shared02.fact298 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact190 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact291 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact339 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(Finite (sp37)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(Countable (sp37)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : FirstCountableTopology (sp37) :=
  propLogic24 _ _ _ Shared00.fact349 Shared02.fact314 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(SecondCountableTopology (sp37)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : ¬(BaireSpace (sp37)) :=
  propLogic18 _ _ _ Shared02.fact288 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : T0Space (sp37) :=
  propLogic24 _ _ _ Shared03.fact659 Shared02.fact333 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact575 («conditional_rule.sum-t-d» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(T1Space (sp18)) :=
  propLogic17 _ _ _ Shared03.fact579 («conditional_rule.sum-t1» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact568 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : ¬(T2Space (sp18)) :=
  propLogic17 _ _ _ Shared03.fact581 («conditional_rule.sum-t2» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : TopologyByExample.DSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact656 Shared03.fact559 («conditional_rule.sum-d-space» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact582 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact573 («conditional_rule.sum-sober» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic17 _ _ _ Shared03.fact533 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact571 («conditional_rule.sum-scott» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact536 («conditional_rule.sum-b-space» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact538 («conditional_rule.sum-c-space» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact654 Shared03.fact555 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(CompactSpace (sp18)) :=
  propLogic22 _ _ _ Shared03.fact642 («conditional_rule.sum-compact» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : LocallyCompactSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact657 Shared03.fact569 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : PrespectralSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact652 Shared03.fact549 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact214 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic22 _ _ _ Shared03.fact640 («conditional_rule.sum-coherent» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic22 _ _ _ Shared03.fact658 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact585 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(Finite (sp18)) :=
  propLogic17 _ _ _ Shared03.fact563 («conditional_rule.sum-finite» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition218 : Nonempty TopologyByExample.OmegaOne := by
  have h440 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h442 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h442
private theorem fact220 : ¬(Countable (sp60)) :=
  have _h441 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h443 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic17 _ _ _ Shared03.fact360 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact221 : ¬(Countable (sp18)) :=
  propLogic22 _ _ _ fact220 («conditional_rule.sum-countable» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : FirstCountableTopology (sp60) :=
  propLogic32 _ _ _ Shared00.fact349 Shared03.fact373 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact223 : FirstCountableTopology (sp18) :=
  propLogic23 _ _ _ fact222 Shared03.fact566 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(SecondCountableTopology (sp60)) :=
  have _h452 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic27 _ _ Shared00.fact352 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact225 : ¬(SecondCountableTopology (sp18)) :=
  propLogic22 _ _ _ fact224 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(BaireSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact537 («conditional_rule.sum-baire» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : T0Space (sp18) :=
  propLogic23 _ _ _ Shared03.fact660 Shared03.fact577 («conditional_rule.sum-t0» (X := (sp60)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : TopologyByExample.TDSpace (sp47) :=
  propLogic24 _ _ _ Shared00.fact329 Shared03.fact392 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : T1Space (sp47) :=
  propLogic24 _ _ _ Shared03.fact645 Shared02.fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic18 _ _ _ Shared02.fact437 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(T2Space (sp47)) :=
  propLogic18 _ _ _ Shared02.fact450 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : TopologyByExample.DSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact655 Shared03.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic18 _ _ _ Shared03.fact400 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic18 _ _ _ Shared03.fact388 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact653 Shared02.fact428 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : ¬(CompactSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : LocallyCompactSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact650 Shared02.fact438 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : PrespectralSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact651 Shared02.fact425 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic18 _ _ _ Shared03.fact358 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic18 _ _ _ Shared02.fact452 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(Finite (sp47)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact247 : ¬(Countable (sp47)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : FirstCountableTopology (sp47) :=
  propLogic24 _ _ _ Shared00.fact349 Shared03.fact374 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(SecondCountableTopology (sp47)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : ¬(BaireSpace (sp47)) :=
  propLogic18 _ _ _ Shared03.fact353 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact251 : T0Space (sp47) :=
  propLogic24 _ _ _ Shared03.fact659 Shared03.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact575 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact253 : ¬(T1Space (sp49)) :=
  propLogic18 _ _ _ Shared03.fact579 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact255 : ¬(T2Space (sp49)) :=
  propLogic18 _ _ _ Shared03.fact581 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : TopologyByExample.DSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact655 Shared03.fact559 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact257 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact582 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact573 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact259 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact653 Shared03.fact555 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : ¬(CompactSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : LocallyCompactSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact650 Shared03.fact569 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : PrespectralSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact651 Shared03.fact549 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic24 _ _ _ Shared00.fact335 Shared03.fact542 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact585 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(Finite (sp49)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : ¬(Countable (sp49)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : FirstCountableTopology (sp49) :=
  propLogic24 _ _ _ Shared00.fact349 Shared03.fact566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : ¬(SecondCountableTopology (sp49)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : ¬(BaireSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact537 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : T0Space (sp49) :=
  propLogic24 _ _ _ Shared03.fact659 Shared03.fact577 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : TopologyByExample.TDSpace (sp54) :=
  propLogic66 _ _ _ Shared00.fact329 Shared01.fact319 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact277 : ¬(T1Space (sp54)) :=
  propLogic26 _ _ _ Shared01.fact321 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact278 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic26 _ _ _ Shared01.fact314 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact279 : ¬(T2Space (sp54)) :=
  propLogic26 _ _ _ Shared01.fact322 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact280 : TopologyByExample.DSpace (sp54) :=
  propLogic66 _ _ _ Shared03.fact655 Shared01.fact311 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact281 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic26 _ _ _ Shared01.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact282 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic26 _ _ _ Shared01.fact318 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact283 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic16 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact284 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic16 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact285 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic16 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact286 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic16 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact287 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic66 _ _ _ Shared03.fact653 Shared01.fact309 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact288 : ¬(CompactSpace (sp54)) :=
  propLogic16 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact289 : LocallyCompactSpace (sp54) :=
  propLogic66 _ _ _ Shared03.fact650 Shared01.fact315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact290 : PrespectralSpace (sp54) :=
  propLogic66 _ _ _ Shared03.fact651 Shared01.fact308 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact291 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic66 _ _ _ Shared00.fact335 Shared01.fact307 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic16 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact293 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic26 _ _ _ Shared01.fact324 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact294 : ¬(Finite (sp54)) :=
  propLogic16 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact295 : ¬(Countable (sp54)) :=
  propLogic16 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact296 : FirstCountableTopology (sp54) :=
  propLogic66 _ _ _ Shared00.fact349 Shared01.fact313 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact297 : ¬(SecondCountableTopology (sp54)) :=
  propLogic16 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact298 : ¬(BaireSpace (sp54)) :=
  propLogic26 _ _ _ Shared01.fact305 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact299 : T0Space (sp54) :=
  propLogic66 _ _ _ Shared03.fact659 Shared01.fact320 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact300 : TopologyByExample.TDSpace (sp66) :=
  propLogic23 _ _ _ Shared00.fact329 Shared03.fact390 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact301 : T1Space (sp66) :=
  propLogic23 _ _ _ Shared03.fact645 Shared03.fact349 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact302 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact567 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact303 : ¬(T2Space (sp66)) :=
  propLogic17 _ _ _ Shared03.fact580 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact304 : TopologyByExample.DSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact655 Shared03.fact363 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact305 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact386 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact306 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact387 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact307 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic17 _ _ _ Shared03.fact531 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact308 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact570 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact309 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact535 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact310 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact534 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact311 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact653 Shared03.fact551 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact312 : ¬(CompactSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact313 : LocallyCompactSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact650 Shared03.fact550 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact314 : PrespectralSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact651 Shared03.fact546 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact315 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic23 _ _ _ Shared00.fact335 Shared01.fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact316 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic22 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact584 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact318 : ¬(Finite (sp66)) :=
  propLogic17 _ _ _ Shared03.fact562 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact319 : ¬(Countable (sp66)) :=
  propLogic22 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact320 : FirstCountableTopology (sp66) :=
  propLogic23 _ _ _ Shared00.fact349 Shared03.fact371 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact321 : ¬(SecondCountableTopology (sp66)) :=
  propLogic22 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact322 : ¬(BaireSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact352 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact323 : T0Space (sp66) :=
  propLogic23 _ _ _ Shared03.fact659 Shared03.fact394 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact324 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic22 _ _ _ Shared02.fact995 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition325 : Nonempty TopologyByExample.NatUpperSpace := by
  have h655 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h655
private theorem fact326 : ¬(T1Space (sp63)) :=
  have _h656 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact327 : ¬(T1Space (sp42)) :=
  propLogic17 _ _ _ fact326 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact328 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h661 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact329 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic17 _ _ _ fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact330 : ¬(T2Space (sp63)) :=
  have _h666 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact331 : ¬(T2Space (sp42)) :=
  propLogic17 _ _ _ fact330 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact332 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic88 _ _ Shared03.fact284 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact334 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic17 _ _ _ fact333 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact335 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic88 _ _ Shared03.fact285 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic17 _ _ _ fact335 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact337 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic22 _ _ _ Shared02.fact967 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact338 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact339 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic22 _ _ _ Shared02.fact970 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact340 : TopologyByExample.CSpace (sp63) :=
  propLogic49 _ _ Shared03.fact269 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact341 : TopologyByExample.CSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact981 fact340 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact342 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic49 _ _ Shared03.fact275 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact343 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact983 fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact344 : ¬(CompactSpace (sp42)) :=
  propLogic22 _ _ _ Shared02.fact978 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact345 : LocallyCompactSpace (sp63) :=
  propLogic49 _ _ Shared03.fact274 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact346 : LocallyCompactSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact982 fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact347 : ¬(PrespectralSpace (sp42)) :=
  propLogic22 _ _ _ Shared02.fact969 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact348 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact975 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact349 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic22 _ _ _ Shared00.fact796 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact350 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h707 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic17 _ _ _ fact350 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact352 : ¬(Finite (sp63)) :=
  propLogic88 _ _ Shared03.fact278 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact353 : ¬(Finite (sp42)) :=
  propLogic17 _ _ _ fact352 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact354 : ¬(Countable (sp42)) :=
  propLogic22 _ _ _ Shared02.fact966 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact355 : FirstCountableTopology (sp63) :=
  propLogic49 _ _ Shared03.fact279 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : FirstCountableTopology (sp42) :=
  propLogic23 _ _ _ Shared02.fact987 fact355 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact357 : SecondCountableTopology (sp63) :=
  propLogic49 _ _ Shared03.fact282 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact358 : SecondCountableTopology (sp42) :=
  propLogic23 _ _ _ Shared02.fact965 fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact359 : ¬(BaireSpace (sp42)) :=
  propLogic22 _ _ _ Shared02.fact972 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact360 : T0Space (sp42) :=
  propLogic23 _ _ _ Shared02.fact964 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact361 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic19 _ _ fact324 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty TopologyByExample.RealScottSpace := by
  have h732 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition363 : Nonempty (sp42) := by
  have h733 : Nonempty TopologyByExample.RealScottSpace := condition362
  let : Nonempty TopologyByExample.RealScottSpace := h733
  have h731 : Nonempty (sp42) := inferInstance
  exact h731
private theorem fact364 : ¬(T1Space (sp19)) :=
  have _h734 : Nonempty (sp42) := condition363
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact365 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h737 : Nonempty (sp42) := condition363
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact366 : ¬(T2Space (sp19)) :=
  have _h740 : Nonempty (sp42) := condition363
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact367 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic19 _ _ fact332 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact368 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic19 _ _ fact334 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact369 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic19 _ _ fact336 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic19 _ _ fact337 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact371 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic19 _ _ fact338 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact372 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic19 _ _ fact339 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact373 : TopologyByExample.CSpace (sp19) :=
  propLogic25 _ _ fact341 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact374 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic25 _ _ fact343 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact375 : CompactSpace (sp19) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact376 : LocallyCompactSpace (sp19) :=
  propLogic25 _ _ fact346 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact377 : ¬(PrespectralSpace (sp19)) :=
  propLogic19 _ _ fact347 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact378 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic25 _ _ fact348 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic19 _ _ fact349 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h769 : Nonempty (sp42) := condition363
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact381 : ¬(Finite (sp19)) :=
  propLogic19 _ _ fact353 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact382 : ¬(Countable (sp19)) :=
  propLogic19 _ _ fact354 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact383 : FirstCountableTopology (sp19) :=
  propLogic25 _ _ fact356 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact384 : SecondCountableTopology (sp19) :=
  propLogic25 _ _ fact358 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact385 : ¬(BaireSpace (sp19)) :=
  propLogic19 _ _ fact359 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact386 : T0Space (sp19) :=
  propLogic25 _ _ fact360 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact387 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic16 _ _ _ Shared01.fact817 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact388 : ¬(T1Space (sp0)) :=
  propLogic16 _ _ _ Shared01.fact825 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic16 _ _ _ Shared01.fact809 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact390 : ¬(T2Space (sp0)) :=
  propLogic16 _ _ _ Shared01.fact830 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact391 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact277 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact392 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic26 _ _ _ fact391 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact393 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact284 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact394 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic26 _ _ _ fact393 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact395 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact285 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact396 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic26 _ _ _ fact395 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact397 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic16 _ _ _ Shared01.fact775 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact398 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact399 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic26 _ _ _ fact398 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact400 : TopologyByExample.BSpace (sp63) :=
  propLogic49 _ _ Shared03.fact267 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact401 : TopologyByExample.BSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact267 fact400 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact402 : TopologyByExample.BSpace (sp0) :=
  propLogic66 _ _ _ Shared01.fact779 fact401 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact403 : TopologyByExample.CSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact269 fact340 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact404 : TopologyByExample.CSpace (sp0) :=
  propLogic66 _ _ _ Shared01.fact782 fact403 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact405 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact275 fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact406 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic66 _ _ _ Shared01.fact797 fact405 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact407 : ¬(CompactSpace (sp0)) :=
  propLogic16 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact408 : LocallyCompactSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact274 fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact409 : LocallyCompactSpace (sp0) :=
  propLogic66 _ _ _ Shared01.fact810 fact408 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact410 : PrespectralSpace (sp63) :=
  propLogic49 _ _ Shared03.fact273 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact411 : PrespectralSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact273 fact410 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact412 : PrespectralSpace (sp0) :=
  propLogic66 _ _ _ Shared01.fact792 fact411 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact413 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact271 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact414 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic66 _ _ _ Shared01.fact785 fact413 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact415 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic16 _ _ _ Shared01.fact812 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact416 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic16 _ _ _ Shared01.fact831 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact417 : ¬(Finite (sp0)) :=
  propLogic16 _ _ _ Shared01.fact800 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact418 : ¬(Countable (sp0)) :=
  propLogic16 _ _ _ Shared01.fact798 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact419 : FirstCountableTopology (sp44) :=
  propLogic23 _ _ _ Shared03.fact279 fact355 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact420 : FirstCountableTopology (sp0) :=
  propLogic66 _ _ _ Shared01.fact803 fact419 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact421 : SecondCountableTopology (sp44) :=
  propLogic23 _ _ _ Shared03.fact282 fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact422 : SecondCountableTopology (sp0) :=
  propLogic66 _ _ _ Shared01.fact815 fact421 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact423 : ¬(BaireSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact268 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact424 : ¬(BaireSpace (sp0)) :=
  propLogic26 _ _ _ fact423 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact425 : T0Space (sp44) :=
  propLogic23 _ _ _ Shared03.fact283 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact426 : T0Space (sp0) :=
  propLogic66 _ _ _ Shared01.fact820 fact425 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact427 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic14 _ _ _ Shared03.fact1076 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact428 : ¬(T1Space (sp10)) :=
  propLogic14 _ _ _ Shared00.fact509 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact429 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic14 _ _ _ Shared00.fact511 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact430 : ¬(T2Space (sp10)) :=
  propLogic14 _ _ _ Shared00.fact514 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact431 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic18 _ _ _ fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact432 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic18 _ _ _ fact393 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact433 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic18 _ _ _ fact395 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact434 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic14 _ _ _ Shared03.fact1032 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact435 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic18 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact436 : TopologyByExample.BSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact1037 fact401 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact437 : TopologyByExample.CSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact1038 fact403 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact438 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact1052 fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact439 : CompactSpace (sp63) :=
  propLogic49 _ _ Shared03.fact272 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact440 : CompactSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact272 fact439 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact441 : CompactSpace (sp10) :=
  propLogic24 _ _ _ Shared02.fact666 fact440 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact442 : LocallyCompactSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact1039 fact408 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact443 : PrespectralSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact1049 fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact444 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic24 _ _ _ Shared01.fact784 fact413 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic14 _ _ _ Shared00.fact512 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic14 _ _ _ Shared00.fact516 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact447 : ¬(Finite (sp10)) :=
  propLogic14 _ _ _ Shared00.fact506 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact448 : ¬(Countable (sp10)) :=
  propLogic14 _ _ _ Shared03.fact1031 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact449 : FirstCountableTopology (sp10) :=
  propLogic24 _ _ _ Shared03.fact1060 fact419 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact450 : SecondCountableTopology (sp10) :=
  propLogic24 _ _ _ Shared03.fact1030 fact421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact451 : ¬(BaireSpace (sp10)) :=
  propLogic18 _ _ _ fact423 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact452 : T0Space (sp10) :=
  propLogic24 _ _ _ Shared03.fact1029 fact425 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact453 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact575 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact454 : ¬(T1Space (sp8)) :=
  propLogic16 _ _ _ Shared03.fact579 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact568 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact456 : ¬(T2Space (sp8)) :=
  propLogic16 _ _ _ Shared03.fact581 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact457 : TopologyByExample.DSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact559 Shared00.fact749 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact458 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact582 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact459 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact573 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact460 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic16 _ _ _ Shared03.fact533 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact571 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact462 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact536 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact463 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact538 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact464 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact555 Shared01.fact846 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact465 : ¬(CompactSpace (sp8)) :=
  propLogic26 _ _ _ Shared01.fact843 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact466 : LocallyCompactSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact569 Shared01.fact862 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact467 : PrespectralSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact549 Shared00.fact747 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact468 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic26 _ _ _ Shared01.fact840 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact469 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic26 _ _ _ Shared01.fact866 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact470 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact585 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact471 : ¬(Finite (sp8)) :=
  propLogic16 _ _ _ Shared03.fact563 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact472 : Countable (sp8) :=
  propLogic66 _ _ _ Shared03.fact557 Shared01.fact850 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact473 : FirstCountableTopology (sp8) :=
  propLogic66 _ _ _ Shared03.fact566 Shared00.fact753 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact474 : SecondCountableTopology (sp8) :=
  propLogic66 _ _ _ Shared03.fact572 Shared00.fact762 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact475 : ¬(BaireSpace (sp8)) :=
  propLogic16 _ _ _ Shared03.fact537 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact476 : T0Space (sp8) :=
  propLogic66 _ _ _ Shared03.fact577 Shared01.fact879 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact477 : TopologyByExample.TDSpace (sp40) :=
  propLogic24 _ _ _ Shared02.fact118 Shared00.fact668 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact478 : ¬(T1Space (sp40)) :=
  propLogic14 _ _ _ Shared03.fact993 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact479 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact979 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact480 : ¬(T2Space (sp40)) :=
  propLogic14 _ _ _ Shared03.fact998 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact481 : TopologyByExample.DSpace (sp40) :=
  propLogic24 _ _ _ Shared02.fact102 Shared00.fact651 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact482 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic18 _ _ _ Shared00.fact674 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact483 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic18 _ _ _ Shared00.fact667 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact484 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic18 _ _ _ Shared00.fact627 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact485 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic18 _ _ _ Shared00.fact665 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact486 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic18 _ _ _ Shared00.fact634 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact487 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic18 _ _ _ Shared00.fact640 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact488 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact967 Shared00.fact649 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact489 : ¬(CompactSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact962 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact490 : LocallyCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact966 Shared00.fact661 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact491 : PrespectralSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact964 Shared00.fact646 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact492 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic18 _ _ _ Shared00.fact641 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact493 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact982 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact978 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact495 : ¬(Finite (sp40)) :=
  propLogic14 _ _ _ Shared03.fact971 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact496 : Countable (sp40) :=
  propLogic24 _ _ _ Shared03.fact969 Shared00.fact650 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact497 : FirstCountableTopology (sp40) :=
  propLogic24 _ _ _ Shared03.fact973 Shared00.fact658 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact498 : SecondCountableTopology (sp40) :=
  propLogic24 _ _ _ Shared03.fact984 Shared00.fact666 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact499 : ¬(BaireSpace (sp40)) :=
  propLogic18 _ _ _ Shared00.fact639 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact500 : T0Space (sp40) :=
  propLogic24 _ _ _ Shared03.fact988 Shared00.fact670 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact501 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic22 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact502 : ¬(T1Space (sp7)) :=
  propLogic22 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact503 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic22 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact504 : ¬(T2Space (sp7)) :=
  propLogic22 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact505 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact277 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact506 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic17 _ _ _ fact505 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact507 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact284 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact508 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic17 _ _ _ fact507 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact509 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact285 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact510 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic17 _ _ _ fact509 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact511 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic22 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact512 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact281 Shared00.fact760 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact513 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic23 _ _ _ Shared03.fact1016 fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact514 : TopologyByExample.BSpace (sp56) :=
  propLogic3 _ _ _ Shared03.fact953 Shared01.fact395 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact515 : TopologyByExample.BSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact267 fact514 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact516 : TopologyByExample.BSpace (sp7) :=
  propLogic23 _ _ _ Shared03.fact547 fact515 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact517 : TopologyByExample.CSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact269 Shared00.fact745 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact518 : TopologyByExample.CSpace (sp7) :=
  propLogic23 _ _ _ Shared03.fact552 fact517 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact519 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact275 Shared01.fact846 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact520 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic23 _ _ _ Shared03.fact554 fact519 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact521 : ¬(CompactSpace (sp30)) :=
  propLogic18 _ _ _ Shared01.fact843 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact522 : ¬(CompactSpace (sp7)) :=
  propLogic17 _ _ _ fact521 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact523 : LocallyCompactSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact274 Shared01.fact862 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact524 : LocallyCompactSpace (sp7) :=
  propLogic23 _ _ _ Shared03.fact553 fact523 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact525 : PrespectralSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact273 Shared00.fact747 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact526 : PrespectralSpace (sp7) :=
  propLogic23 _ _ _ Shared03.fact548 fact525 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact527 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic18 _ _ _ Shared01.fact840 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact528 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic17 _ _ _ fact527 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact529 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ _ Shared01.fact866 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic17 _ _ _ fact529 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic22 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact532 : ¬(Finite (sp7)) :=
  propLogic22 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact533 : Countable (sp30) :=
  propLogic24 _ _ _ Shared03.fact276 Shared01.fact850 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact534 : Countable (sp7) :=
  propLogic23 _ _ _ Shared03.fact556 fact533 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact535 : FirstCountableTopology (sp30) :=
  propLogic24 _ _ _ Shared03.fact279 Shared00.fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact536 : FirstCountableTopology (sp7) :=
  propLogic23 _ _ _ Shared03.fact565 fact535 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact537 : SecondCountableTopology (sp30) :=
  propLogic24 _ _ _ Shared03.fact282 Shared00.fact762 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact538 : SecondCountableTopology (sp7) :=
  propLogic23 _ _ _ Shared03.fact564 fact537 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact539 : ¬(BaireSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact268 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact540 : ¬(BaireSpace (sp7)) :=
  propLogic17 _ _ _ fact539 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact541 : T0Space (sp30) :=
  propLogic24 _ _ _ Shared03.fact283 Shared01.fact879 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact542 : T0Space (sp7) :=
  propLogic23 _ _ _ Shared03.fact576 fact541 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact543 : TopologyByExample.TDSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact286 Shared00.fact766 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact544 : ¬(T1Space (sp30)) :=
  propLogic14 _ _ _ Shared03.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact545 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact280 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact546 : ¬(T2Space (sp30)) :=
  propLogic14 _ _ _ Shared03.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact547 : AlexandrovDiscrete (sp56) :=
  propLogic3 _ _ _ Shared03.fact952 Shared01.fact393 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact548 : AlexandrovDiscrete (sp30) :=
  propLogic24 _ _ _ Shared03.fact266 fact547 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact549 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact290 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact550 : ¬(Finite (sp30)) :=
  propLogic14 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact551 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact552 : ¬(T1Space (sp36)) :=
  propLogic14 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact554 : ¬(T2Space (sp36)) :=
  propLogic14 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact555 : TopologyByExample.DSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact558 Shared00.fact651 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact674 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact667 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic14 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact559 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact665 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact560 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact634 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact561 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact640 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact562 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact554 Shared00.fact649 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact563 : CompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact544 Shared00.fact643 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact564 : LocallyCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact553 Shared00.fact661 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact565 : PrespectralSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact548 Shared00.fact646 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact566 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact641 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact662 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact569 : ¬(Finite (sp36)) :=
  propLogic14 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact570 : Countable (sp36) :=
  propLogic24 _ _ _ Shared03.fact556 Shared00.fact650 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact571 : FirstCountableTopology (sp36) :=
  propLogic24 _ _ _ Shared03.fact565 Shared00.fact658 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact572 : SecondCountableTopology (sp36) :=
  propLogic24 _ _ _ Shared03.fact564 Shared00.fact666 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact573 : ¬(BaireSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact639 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact574 : T0Space (sp36) :=
  propLogic24 _ _ _ Shared03.fact576 Shared00.fact670 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact575 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic16 _ _ _ Shared03.fact986 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact576 : ¬(T1Space (sp2)) :=
  propLogic16 _ _ _ Shared03.fact994 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic16 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact578 : ¬(T2Space (sp2)) :=
  propLogic16 _ _ _ Shared03.fact999 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact579 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic26 _ _ _ fact391 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact580 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic26 _ _ _ fact393 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic26 _ _ _ fact395 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic16 _ _ _ Shared03.fact951 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact583 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic26 _ _ _ fact398 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact584 : TopologyByExample.BSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact954 fact401 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact585 : TopologyByExample.CSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact956 fact403 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact586 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact968 fact405 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact587 : ¬(CompactSpace (sp2)) :=
  propLogic16 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact588 : LocallyCompactSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact981 fact408 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact589 : PrespectralSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact965 fact411 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact590 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact959 fact413 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact591 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic16 _ _ _ Shared03.fact983 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact592 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic16 _ _ _ Shared03.fact1000 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact593 : ¬(Finite (sp2)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact594 : Countable (sp44) :=
  propLogic23 _ _ _ Shared03.fact276 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact595 : Countable (sp2) :=
  propLogic66 _ _ _ Shared03.fact970 fact594 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact596 : FirstCountableTopology (sp2) :=
  propLogic66 _ _ _ Shared03.fact974 fact419 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact597 : SecondCountableTopology (sp2) :=
  propLogic66 _ _ _ Shared03.fact985 fact421 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact598 : ¬(BaireSpace (sp2)) :=
  propLogic26 _ _ _ fact423 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact599 : T0Space (sp2) :=
  propLogic66 _ _ _ Shared03.fact989 fact425 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact600 : TopologyByExample.TDSpace (sp63) :=
  propLogic49 _ _ Shared03.fact286 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact601 : TopologyByExample.TDSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact286 fact600 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact602 : TopologyByExample.TDSpace (sp16) :=
  propLogic23 _ _ _ Shared02.fact118 fact601 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact603 : ¬(T1Space (sp16)) :=
  propLogic22 _ _ _ Shared03.fact993 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact604 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic22 _ _ _ Shared03.fact979 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact605 : ¬(T2Space (sp16)) :=
  propLogic22 _ _ _ Shared03.fact998 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact606 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic17 _ _ _ fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact607 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic17 _ _ _ fact393 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic17 _ _ _ fact395 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact609 : AlexandrovDiscrete (sp63) :=
  propLogic4 _ _ Shared03.fact266 (fun _ ↦ «conditional_rule.closed-extension-alexandrov» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact610 : AlexandrovDiscrete (sp44) :=
  propLogic23 _ _ _ Shared03.fact266 fact609 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact611 : AlexandrovDiscrete (sp16) :=
  propLogic23 _ _ _ Shared03.fact952 fact610 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic17 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact613 : TopologyByExample.BSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact953 fact401 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact614 : TopologyByExample.CSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact955 fact403 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact615 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact967 fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact616 : ¬(CompactSpace (sp16)) :=
  propLogic22 _ _ _ Shared03.fact962 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact617 : LocallyCompactSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact966 fact408 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact618 : PrespectralSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact964 fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact619 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact958 fact413 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact620 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic22 _ _ _ Shared03.fact982 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact621 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic22 _ _ _ Shared03.fact978 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact622 : ¬(Finite (sp16)) :=
  propLogic22 _ _ _ Shared03.fact971 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact623 : Countable (sp16) :=
  propLogic23 _ _ _ Shared03.fact969 fact594 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact624 : FirstCountableTopology (sp16) :=
  propLogic23 _ _ _ Shared03.fact973 fact419 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact625 : SecondCountableTopology (sp16) :=
  propLogic23 _ _ _ Shared03.fact984 fact421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact626 : ¬(BaireSpace (sp16)) :=
  propLogic17 _ _ _ fact423 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact627 : T0Space (sp16) :=
  propLogic23 _ _ _ Shared03.fact988 fact425 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact628 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic14 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact629 : ¬(T1Space (sp46)) :=
  propLogic14 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact630 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic14 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact631 : ¬(T2Space (sp46)) :=
  propLogic14 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact632 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact469 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact633 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact478 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact634 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact475 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact635 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic14 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact636 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact460 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact638 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact462 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact639 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact554 Shared02.fact467 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact640 : CompactSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact544 Shared02.fact465 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact641 : LocallyCompactSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact553 Shared02.fact471 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact642 : PrespectralSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact548 Shared02.fact466 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact643 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact957 Shared02.fact464 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact644 : TopologicalSpace.NoetherianSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact540 Shared02.fact463 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact645 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic14 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact646 : ¬(Finite (sp46)) :=
  propLogic14 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact647 : Countable (sp46) :=
  propLogic24 _ _ _ Shared03.fact556 Shared02.fact468 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact648 : FirstCountableTopology (sp46) :=
  propLogic24 _ _ _ Shared03.fact565 Shared02.fact470 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact649 : SecondCountableTopology (sp46) :=
  propLogic24 _ _ _ Shared03.fact564 Shared02.fact474 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact650 : ¬(BaireSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact461 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact651 : T0Space (sp46) :=
  propLogic24 _ _ _ Shared03.fact576 Shared02.fact477 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition652 : Nonempty (CofiniteTopology ℕ) := by
  have h1315 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1315
  have h1314 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1315
    exact (inferInstance))
  exact h1314
private theorem fact653 : ¬(T1Space (sp65)) :=
  have _h1316 : Nonempty (CofiniteTopology ℕ) := condition652
  have _h1317 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic26 _ _ _ Shared03.fact287 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact654 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1320 : Nonempty (CofiniteTopology ℕ) := condition652
  have _h1321 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic61 _ _ _ Shared03.fact567 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : ¬(T2Space (sp65)) :=
  have _h1324 : Nonempty (CofiniteTopology ℕ) := condition652
  have _h1325 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic16 _ _ _ Shared03.fact580 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact656 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1328 : Nonempty (CofiniteTopology ℕ) := condition652
  have _h1329 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic16 _ _ _ Shared03.fact584 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : ¬(Finite (sp65)) :=
  have _h1332 : Nonempty (CofiniteTopology ℕ) := condition652
  have _h1333 : Nonempty TopologyByExample.NatUpperSpace := condition325
  propLogic16 _ _ _ Shared03.fact562 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact658 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact659 : ¬(T1Space (sp13)) :=
  propLogic22 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact660 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact661 : ¬(T2Space (sp13)) :=
  propLogic22 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact662 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic17 _ _ _ fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact663 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic17 _ _ _ fact393 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact664 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic17 _ _ _ fact395 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact665 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic22 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact666 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic17 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact667 : TopologyByExample.BSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact547 fact401 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact668 : TopologyByExample.CSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact552 fact403 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact669 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact554 fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact670 : CompactSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact544 fact440 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact671 : LocallyCompactSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact553 fact408 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact672 : PrespectralSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact548 fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact673 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact957 fact413 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact674 : TopologicalSpace.NoetherianSpace (sp63) :=
  propLogic49 _ _ Shared03.fact270 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : TopologicalSpace.NoetherianSpace (sp44) :=
  propLogic23 _ _ _ Shared03.fact270 fact674 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact676 : TopologicalSpace.NoetherianSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact540 fact675 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact677 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic22 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact678 : ¬(Finite (sp13)) :=
  propLogic22 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact679 : Countable (sp13) :=
  propLogic23 _ _ _ Shared03.fact556 fact594 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact680 : FirstCountableTopology (sp13) :=
  propLogic23 _ _ _ Shared03.fact565 fact419 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact681 : SecondCountableTopology (sp13) :=
  propLogic23 _ _ _ Shared03.fact564 fact421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact682 : ¬(BaireSpace (sp13)) :=
  propLogic17 _ _ _ fact423 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact683 : T0Space (sp13) :=
  propLogic23 _ _ _ Shared03.fact576 fact425 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact684 : ¬(T1Space (sp44)) :=
  propLogic22 _ _ _ Shared03.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact685 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact280 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact686 : ¬(T2Space (sp44)) :=
  propLogic22 _ _ _ Shared03.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact687 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact290 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact688 : ¬(Finite (sp44)) :=
  propLogic22 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact689 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ Shared03.fact540 Shared03.fact270 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic16 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact691 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic16 _ _ _ Shared00.fact730 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact692 : ¬(T1Space (sp20)) :=
  propLogic16 _ _ _ Shared00.fact734 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact693 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic16 _ _ _ Shared00.fact722 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact694 : ¬(T2Space (sp20)) :=
  propLogic16 _ _ _ Shared00.fact736 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact695 : TopologyByExample.DSpace (sp20) :=
  propLogic66 _ _ _ Shared00.fact716 Shared03.fact656 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact696 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic16 _ _ _ Shared00.fact737 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact697 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic16 _ _ _ Shared00.fact728 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact698 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic16 _ _ _ Shared00.fact682 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact699 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic16 _ _ _ Shared00.fact726 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact700 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic16 _ _ _ Shared00.fact689 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact701 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic16 _ _ _ Shared00.fact697 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact702 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic66 _ _ _ Shared00.fact709 Shared03.fact654 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact703 : ¬(CompactSpace (sp20)) :=
  propLogic26 _ _ _ Shared03.fact642 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact704 : LocallyCompactSpace (sp20) :=
  propLogic66 _ _ _ Shared00.fact723 Shared03.fact657 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact705 : PrespectralSpace (sp20) :=
  propLogic66 _ _ _ Shared00.fact705 Shared03.fact652 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact706 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic26 _ _ _ Shared03.fact640 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact707 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic26 _ _ _ Shared03.fact658 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact708 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic16 _ _ _ Shared00.fact740 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact709 : ¬(Finite (sp20)) :=
  propLogic16 _ _ _ Shared00.fact719 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact710 : ¬(Countable (sp20)) :=
  propLogic16 _ _ _ Shared00.fact713 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact711 : ¬(FirstCountableTopology (sp20)) :=
  propLogic16 _ _ _ Shared00.fact720 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact712 : ¬(SecondCountableTopology (sp20)) :=
  propLogic16 _ _ _ Shared00.fact727 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact713 : BaireSpace (sp20) :=
  propLogic66 _ _ _ Shared00.fact696 Shared03.fact639 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact714 : T0Space (sp20) :=
  propLogic66 _ _ _ Shared00.fact732 Shared03.fact660 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp60)))
private theorem fact715 : TopologyByExample.TDSpace (sp45) :=
  propLogic24 _ _ _ Shared00.fact329 Shared01.fact525 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact716 : ¬(T1Space (sp45)) :=
  propLogic18 _ _ _ Shared01.fact528 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact717 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic18 _ _ _ Shared01.fact522 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact718 : ¬(T2Space (sp45)) :=
  propLogic18 _ _ _ Shared01.fact529 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact719 : TopologyByExample.DSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact655 Shared01.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact720 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic18 _ _ _ Shared01.fact530 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact721 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic18 _ _ _ Shared01.fact524 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact722 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact723 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact724 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact725 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact726 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact653 Shared01.fact518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact727 : ¬(CompactSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact728 : LocallyCompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact650 Shared01.fact523 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact729 : PrespectralSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact651 Shared01.fact516 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact730 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic18 _ _ _ Shared01.fact513 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact731 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact732 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic18 _ _ _ Shared01.fact531 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact733 : ¬(Finite (sp45)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact734 : ¬(Countable (sp45)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact735 : ¬(FirstCountableTopology (sp45)) :=
  propLogic18 _ _ _ Shared01.fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact736 : ¬(SecondCountableTopology (sp45)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact737 : BaireSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact637 Shared01.fact512 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact738 : T0Space (sp45) :=
  propLogic24 _ _ _ Shared03.fact659 Shared01.fact526 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact739 : TopologyByExample.TDSpace (sp48) :=
  propLogic24 _ _ _ Shared00.fact329 Shared02.fact500 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact740 : T1Space (sp48) :=
  propLogic24 _ _ _ Shared03.fact645 Shared02.fact502 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact741 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic18 _ _ _ Shared02.fact494 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact742 : ¬(T2Space (sp48)) :=
  propLogic18 _ _ _ Shared02.fact503 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact743 : TopologyByExample.DSpace (sp48) :=
  propLogic24 _ _ _ Shared03.fact655 Shared02.fact491 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact744 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic18 _ _ _ Shared02.fact504 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact745 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic18 _ _ _ Shared02.fact499 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact746 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact747 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact748 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact749 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact750 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic24 _ _ _ Shared03.fact653 Shared02.fact489 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : ¬(CompactSpace (sp48)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact752 : LocallyCompactSpace (sp48) :=
  propLogic24 _ _ _ Shared03.fact650 Shared02.fact495 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : PrespectralSpace (sp48) :=
  propLogic24 _ _ _ Shared03.fact651 Shared02.fact488 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact754 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic18 _ _ _ Shared02.fact485 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic18 _ _ _ Shared02.fact505 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : ¬(Finite (sp48)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : ¬(Countable (sp48)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(FirstCountableTopology (sp48)) :=
  propLogic18 _ _ _ Shared02.fact493 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(SecondCountableTopology (sp48)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : BaireSpace (sp48) :=
  propLogic24 _ _ _ Shared03.fact637 Shared02.fact483 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : T0Space (sp48) :=
  propLogic24 _ _ _ Shared03.fact659 Shared02.fact501 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : TopologyByExample.TDSpace (sp26) :=
  propLogic25 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition764 : Nonempty (sp51) := by
  have h1549 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h1549
  have h1548 : Nonempty (sp51) := inferInstance
  exact h1548
private theorem fact765 : ¬(T1Space (sp26)) :=
  have _h1550 : Nonempty (sp51) := condition764
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact766 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1553 : Nonempty (sp51) := condition764
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact767 : ¬(T2Space (sp26)) :=
  have _h1556 : Nonempty (sp51) := condition764
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact768 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic19 _ _ fact52 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact769 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic19 _ _ fact53 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact770 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic19 _ _ fact54 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact771 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic15 _ _ fact55 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact772 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic30 _ _ _ fact56 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact773 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic19 _ _ fact57 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact774 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic19 _ _ fact58 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact775 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic25 _ _ fact59 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact776 : ¬(CompactSpace (sp26)) :=
  propLogic19 _ _ fact60 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact777 : LocallyCompactSpace (sp26) :=
  propLogic25 _ _ fact61 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact778 : PrespectralSpace (sp26) :=
  propLogic25 _ _ fact62 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact779 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic25 _ _ fact63 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact780 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic19 _ _ fact64 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact781 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1585 : Nonempty (sp51) := condition764
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact782 : ¬(Finite (sp26)) :=
  propLogic19 _ _ fact66 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact783 : ¬(Countable (sp26)) :=
  propLogic19 _ _ fact67 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact784 : ¬(FirstCountableTopology (sp26)) :=
  propLogic19 _ _ fact68 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact785 : ¬(SecondCountableTopology (sp26)) :=
  propLogic19 _ _ fact69 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact786 : BaireSpace (sp26) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact787 : T0Space (sp26) :=
  propLogic25 _ _ fact71 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact788 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic18 _ _ _ Shared00.fact730 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact789 : ¬(T1Space (sp52)) :=
  propLogic18 _ _ _ Shared00.fact734 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact790 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic18 _ _ _ Shared00.fact722 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact791 : ¬(T2Space (sp52)) :=
  propLogic18 _ _ _ Shared00.fact736 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact792 : TopologyByExample.DSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact655 Shared00.fact716 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact793 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic18 _ _ _ Shared00.fact737 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact794 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic18 _ _ _ Shared00.fact728 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact795 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact796 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact797 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact798 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact799 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact653 Shared00.fact709 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact800 : ¬(CompactSpace (sp52)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact801 : LocallyCompactSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact650 Shared00.fact723 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact802 : PrespectralSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact651 Shared00.fact705 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact803 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic24 _ _ _ Shared00.fact335 Shared00.fact700 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact804 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact805 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic18 _ _ _ Shared00.fact740 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact806 : ¬(Finite (sp52)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact807 : ¬(Countable (sp52)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact808 : ¬(FirstCountableTopology (sp52)) :=
  propLogic18 _ _ _ Shared00.fact720 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact809 : ¬(SecondCountableTopology (sp52)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact810 : BaireSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact637 Shared00.fact696 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact811 : T0Space (sp52) :=
  propLogic24 _ _ _ Shared03.fact659 Shared00.fact732 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact812 : TopologyByExample.TDSpace (sp55) :=
  propLogic66 _ _ _ Shared00.fact329 Shared02.fact270 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact813 : ¬(T1Space (sp55)) :=
  propLogic26 _ _ _ Shared02.fact273 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact814 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic26 _ _ _ Shared02.fact263 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact815 : ¬(T2Space (sp55)) :=
  propLogic26 _ _ _ Shared02.fact274 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact816 : TopologyByExample.DSpace (sp55) :=
  propLogic66 _ _ _ Shared03.fact655 Shared02.fact257 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact817 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic26 _ _ _ Shared02.fact275 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact818 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic26 _ _ _ Shared02.fact269 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact819 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic16 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact820 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic16 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact821 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic16 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic16 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact823 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic66 _ _ _ Shared03.fact653 Shared02.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact824 : ¬(CompactSpace (sp55)) :=
  propLogic16 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact825 : LocallyCompactSpace (sp55) :=
  propLogic66 _ _ _ Shared03.fact650 Shared02.fact264 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact826 : PrespectralSpace (sp55) :=
  propLogic66 _ _ _ Shared03.fact651 Shared02.fact249 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact827 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic66 _ _ _ Shared00.fact335 Shared02.fact247 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic16 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic26 _ _ _ Shared02.fact276 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact830 : ¬(Finite (sp55)) :=
  propLogic16 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact831 : ¬(Countable (sp55)) :=
  propLogic16 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact832 : ¬(FirstCountableTopology (sp55)) :=
  propLogic26 _ _ _ Shared02.fact261 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact833 : ¬(SecondCountableTopology (sp55)) :=
  propLogic16 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact834 : BaireSpace (sp55) :=
  propLogic66 _ _ _ Shared03.fact637 Shared02.fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact835 : T0Space (sp55) :=
  propLogic66 _ _ _ Shared03.fact659 Shared02.fact272 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact836 : TopologyByExample.TDSpace (sp67) :=
  propLogic23 _ _ _ Shared00.fact329 Shared03.fact621 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact837 : T1Space (sp67) :=
  propLogic23 _ _ _ Shared03.fact645 Shared03.fact590 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact838 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic17 _ _ _ Shared03.fact618 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact839 : ¬(T2Space (sp67)) :=
  propLogic17 _ _ _ Shared03.fact630 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact840 : TopologyByExample.DSpace (sp67) :=
  propLogic23 _ _ _ Shared03.fact655 Shared03.fact591 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact841 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic17 _ _ _ Shared03.fact592 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact842 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic17 _ _ _ Shared03.fact593 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact843 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic17 _ _ _ Shared03.fact587 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic17 _ _ _ Shared03.fact622 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact845 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic17 _ _ _ Shared03.fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact846 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic17 _ _ _ Shared03.fact594 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact847 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic23 _ _ _ Shared03.fact653 Shared03.fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact848 : ¬(CompactSpace (sp67)) :=
  propLogic22 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact849 : LocallyCompactSpace (sp67) :=
  propLogic23 _ _ _ Shared03.fact650 Shared03.fact606 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact850 : PrespectralSpace (sp67) :=
  propLogic23 _ _ _ Shared03.fact651 Shared03.fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact851 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic23 _ _ _ Shared00.fact335 Shared02.fact246 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact852 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic22 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic17 _ _ _ Shared03.fact634 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact854 : ¬(Finite (sp67)) :=
  propLogic17 _ _ _ Shared03.fact615 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact855 : ¬(Countable (sp67)) :=
  propLogic17 _ _ _ Shared03.fact611 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact856 : ¬(FirstCountableTopology (sp67)) :=
  propLogic17 _ _ _ Shared03.fact586 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact857 : ¬(SecondCountableTopology (sp67)) :=
  propLogic17 _ _ _ Shared03.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact858 : BaireSpace (sp67) :=
  propLogic23 _ _ _ Shared03.fact637 Shared02.fact242 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact859 : T0Space (sp67) :=
  propLogic23 _ _ _ Shared03.fact659 Shared03.fact627 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact860 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic19 _ _ fact120 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact861 : ¬(T1Space (sp14)) :=
  have _h1746 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1749 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact863 : ¬(T2Space (sp14)) :=
  have _h1752 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact864 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic19 _ _ fact125 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic19 _ _ fact126 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic19 _ _ fact127 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ fact128 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact868 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic30 _ _ _ fact130 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic19 _ _ fact131 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic19 _ _ fact132 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact871 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic19 _ _ fact133 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact872 : ¬(CompactSpace (sp14)) :=
  propLogic19 _ _ fact134 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact873 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic19 _ _ fact135 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact874 : ¬(PrespectralSpace (sp14)) :=
  propLogic19 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact875 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic25 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic19 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1781 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact878 : ¬(Finite (sp14)) :=
  propLogic19 _ _ fact141 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact879 : Countable (sp14) :=
  propLogic25 _ _ fact143 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact880 : ¬(FirstCountableTopology (sp14)) :=
  propLogic19 _ _ fact144 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact881 : ¬(SecondCountableTopology (sp14)) :=
  propLogic19 _ _ fact145 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact882 : BaireSpace (sp14) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact883 : T0Space (sp14) :=
  propLogic25 _ _ fact148 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact884 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic88 _ _ fact149 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact885 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic88 _ _ fact155 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact886 : ¬(T1Space (sp3)) :=
  propLogic5 _ _ fact885 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp3)))
private theorem fact887 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic88 _ _ fact156 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic0 _ _ fact887 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact889 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic20 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact890 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h1810 : Nonempty (sp38) := condition151
  propLogic28 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact891 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic27 _ _ fact890 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact892 : ¬(T2Space (sp3)) :=
  propLogic36 _ _ _ fact889 fact891 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact893 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic88 _ _ fact157 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact894 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic27 _ _ fact158 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact895 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact159 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact896 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic88 _ _ fact160 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact897 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic88 _ _ fact161 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact898 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic88 _ _ fact162 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact899 : CompactSpace (sp3) :=
  propLogic49 _ _ fact163 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact900 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic88 _ _ fact164 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact901 : ¬(PrespectralSpace (sp3)) :=
  propLogic88 _ _ fact165 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact902 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic49 _ _ fact166 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact903 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic88 _ _ fact167 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact904 : LocallyPathConnectedSpace (sp3) :=
  propLogic20 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp15)))
private theorem fact905 : LocallyConnectedSpace (sp3) :=
  propLogic4 _ _ fact904 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact906 : CountablyCompactSpace (sp15) :=
  propLogic20 _ («conditional_rule.open-extension-countably-compact» (X := (sp38)))
private theorem fact907 : CountablyCompactSpace (sp3) :=
  propLogic49 _ _ fact906 («conditional_rule.closed-extension-countably-compact» (X := (sp15)))
private theorem fact908 : ¬(FirstCountableTopology (sp3)) :=
  propLogic88 _ _ fact171 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact909 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic34 _ _ _ fact907 fact908 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic34 _ _ _ fact905 fact909 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact911 : ¬(Finite (sp3)) :=
  propLogic88 _ _ fact169 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact912 : Countable (sp3) :=
  propLogic49 _ _ fact170 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact913 : ¬(SecondCountableTopology (sp3)) :=
  propLogic88 _ _ fact172 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact914 : BaireSpace (sp3) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact915 : T0Space (sp3) :=
  propLogic49 _ _ fact174 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact916 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic17 _ _ _ Shared02.fact396 («conditional_rule.sum-t-d» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact917 : ¬(T1Space (sp5)) :=
  propLogic17 _ _ _ Shared02.fact399 («conditional_rule.sum-t1» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact918 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic17 _ _ _ Shared02.fact389 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact919 : ¬(T2Space (sp5)) :=
  propLogic17 _ _ _ Shared02.fact401 («conditional_rule.sum-t2» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact920 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic17 _ _ _ Shared02.fact377 («conditional_rule.sum-d-space» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact921 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic17 _ _ _ Shared02.fact402 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact922 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic17 _ _ _ Shared02.fact395 («conditional_rule.sum-sober» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact923 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic17 _ _ _ Shared02.fact345 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact924 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic17 _ _ _ Shared02.fact391 («conditional_rule.sum-scott» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact925 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h1880 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h1881 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic17 _ _ _ Shared03.fact345 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact926 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic22 _ _ _ fact925 («conditional_rule.sum-b-space» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact927 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h1886 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h1887 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic17 _ _ _ Shared03.fact344 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact928 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic22 _ _ _ fact927 («conditional_rule.sum-c-space» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact929 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact654 Shared02.fact372 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact930 : ¬(CompactSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact642 («conditional_rule.sum-compact» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact931 : LocallyCompactSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact657 Shared02.fact390 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact932 : PrespectralSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact652 Shared02.fact368 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact933 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact640 («conditional_rule.sum-coherent» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact934 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact658 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact935 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic17 _ _ _ Shared02.fact409 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact936 : ¬(Finite (sp5)) :=
  propLogic17 _ _ _ Shared02.fact380 («conditional_rule.sum-finite» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact937 : ¬(Countable (sp5)) :=
  propLogic17 _ _ _ Shared02.fact375 («conditional_rule.sum-countable» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact938 : FirstCountableTopology (sp5) :=
  propLogic23 _ _ _ fact222 Shared02.fact385 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact939 : ¬(SecondCountableTopology (sp5)) :=
  propLogic17 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : BaireSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact639 Shared02.fact356 («conditional_rule.sum-baire» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : T0Space (sp5) :=
  propLogic23 _ _ _ Shared03.fact660 Shared02.fact397 («conditional_rule.sum-t0» (X := (sp60)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : TopologyByExample.TDSpace (sp24) :=
  propLogic24 _ _ _ Shared00.fact329 Shared03.fact483 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact943 : ¬(T1Space (sp24)) :=
  propLogic18 _ _ _ Shared03.fact486 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact944 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact471 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact945 : ¬(T2Space (sp24)) :=
  propLogic18 _ _ _ Shared03.fact488 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact946 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact466 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact947 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact489 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact948 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact481 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact949 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact950 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact952 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact953 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact653 Shared03.fact463 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact954 : ¬(CompactSpace (sp24)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact955 : LocallyCompactSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact650 Shared03.fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact956 : PrespectralSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact651 Shared03.fact459 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact957 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact453 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact490 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : ¬(Finite (sp24)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : ¬(Countable (sp24)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : FirstCountableTopology (sp24) :=
  propLogic24 _ _ _ Shared00.fact349 Shared03.fact469 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : ¬(SecondCountableTopology (sp24)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : BaireSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact637 Shared03.fact451 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact965 : T0Space (sp24) :=
  propLogic24 _ _ _ Shared03.fact659 Shared03.fact484 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic19 _ _ fact199 («conditional_rule.closed-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition967 : Nonempty (sp60) := by
  have h1969 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h1969
  have h1970 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1970
  have h1968 : Nonempty (sp60) := inferInstance
  exact h1968
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition968 : Nonempty (sp18) := by
  have h1971 : Nonempty (sp60) := condition967
  let : Nonempty (sp60) := h1971
  have h1967 : Nonempty (sp18) := inferInstance
  exact h1967
private theorem fact969 : ¬(T1Space (sp4)) :=
  have _h1972 : Nonempty (sp18) := condition968
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact970 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1975 : Nonempty (sp18) := condition968
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact971 : ¬(T2Space (sp4)) :=
  have _h1978 : Nonempty (sp18) := condition968
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact972 : TopologyByExample.DSpace (sp4) :=
  propLogic25 _ _ fact203 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact973 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic19 _ _ fact204 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact974 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic19 _ _ fact205 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact975 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic15 _ _ fact206 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact976 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic30 _ _ _ fact207 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact977 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic19 _ _ fact208 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact978 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic19 _ _ fact209 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact979 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic25 _ _ fact210 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact980 : ¬(CompactSpace (sp4)) :=
  propLogic19 _ _ fact211 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact981 : LocallyCompactSpace (sp4) :=
  propLogic25 _ _ fact212 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact982 : PrespectralSpace (sp4) :=
  propLogic25 _ _ fact213 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact983 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic19 _ _ fact214 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact984 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic19 _ _ fact215 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact985 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2007 : Nonempty (sp18) := condition968
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact986 : ¬(Finite (sp4)) :=
  propLogic19 _ _ fact217 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact987 : ¬(Countable (sp4)) :=
  propLogic19 _ _ fact221 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact988 : FirstCountableTopology (sp4) :=
  propLogic25 _ _ fact223 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact989 : ¬(SecondCountableTopology (sp4)) :=
  propLogic19 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact990 : BaireSpace (sp4) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact991 : T0Space (sp4) :=
  propLogic25 _ _ fact227 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact992 : TopologyByExample.TDSpace (sp22) :=
  propLogic25 _ _ fact228 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition993 : Nonempty (sp47) := by
  have h2025 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2025
  have h2024 : Nonempty (sp47) := inferInstance
  exact h2024
private theorem fact994 : ¬(T1Space (sp22)) :=
  have _h2026 : Nonempty (sp47) := condition993
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact995 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2029 : Nonempty (sp47) := condition993
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact996 : ¬(T2Space (sp22)) :=
  have _h2032 : Nonempty (sp47) := condition993
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact997 : TopologyByExample.DSpace (sp22) :=
  propLogic25 _ _ fact232 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact998 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic19 _ _ fact233 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact999 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic19 _ _ fact234 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic15 _ _ fact235 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic30 _ _ _ fact236 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic19 _ _ fact237 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic19 _ _ fact238 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1004 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic25 _ _ fact239 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1005 : ¬(CompactSpace (sp22)) :=
  propLogic19 _ _ fact240 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1006 : LocallyCompactSpace (sp22) :=
  propLogic25 _ _ fact241 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1007 : PrespectralSpace (sp22) :=
  propLogic25 _ _ fact242 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1008 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic19 _ _ fact243 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic19 _ _ fact244 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1010 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2061 : Nonempty (sp47) := condition993
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1011 : ¬(Finite (sp22)) :=
  propLogic19 _ _ fact246 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1012 : ¬(Countable (sp22)) :=
  propLogic19 _ _ fact247 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1013 : FirstCountableTopology (sp22) :=
  propLogic25 _ _ fact248 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1014 : ¬(SecondCountableTopology (sp22)) :=
  propLogic19 _ _ fact249 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1015 : BaireSpace (sp22) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1016 : T0Space (sp22) :=
  propLogic25 _ _ fact251 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1017 : TopologyByExample.TDSpace (sp60) :=
  propLogic32 _ _ _ Shared00.fact329 Shared03.fact391 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1018 : T1Space (sp60) :=
  propLogic32 _ _ _ Shared03.fact645 Shared03.fact336 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1019 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2080 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2081 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic78 _ _ _ Shared03.fact470 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1020 : ¬(T2Space (sp60)) :=
  have _h2084 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2085 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic17 _ _ _ Shared03.fact487 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1021 : TopologyByExample.SoberSpace (sp60) :=
  propLogic32 _ _ _ Shared00.fact353 Shared03.fact449 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1022 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic2 _ _ fact1021 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact1023 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h2092 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2093 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic17 _ _ _ Shared03.fact339 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1024 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h2096 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2097 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic70 _ _ _ _ _ Shared03.fact381 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2100 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2101 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic17 _ _ _ Shared03.fact337 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1026 : ¬(Finite (sp60)) :=
  have _h2104 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2105 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic17 _ _ _ Shared03.fact367 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1027 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic18 _ _ _ Shared02.fact396 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(T1Space (sp29)) :=
  propLogic18 _ _ _ Shared02.fact399 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic18 _ _ _ Shared02.fact389 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : ¬(T2Space (sp29)) :=
  propLogic18 _ _ _ Shared02.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic18 _ _ _ Shared02.fact377 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic18 _ _ _ Shared02.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic18 _ _ _ Shared02.fact395 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic14 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1036 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1037 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1038 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact653 Shared02.fact372 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1039 : ¬(CompactSpace (sp29)) :=
  propLogic14 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1040 : LocallyCompactSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact650 Shared02.fact390 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1041 : PrespectralSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact651 Shared02.fact368 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1042 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic24 _ _ _ Shared00.fact335 Shared02.fact362 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1043 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1044 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic18 _ _ _ Shared02.fact409 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1045 : ¬(Finite (sp29)) :=
  propLogic14 _ _ _ Shared00.fact348 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1046 : ¬(Countable (sp29)) :=
  propLogic14 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1047 : FirstCountableTopology (sp29) :=
  propLogic24 _ _ _ Shared00.fact349 Shared02.fact385 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1048 : ¬(SecondCountableTopology (sp29)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1049 : BaireSpace (sp29) :=
  propLogic24 _ _ _ Shared03.fact637 Shared02.fact356 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1050 : T0Space (sp29) :=
  propLogic24 _ _ _ Shared03.fact659 Shared02.fact397 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1051 : TopologyByExample.TDSpace (sp57) :=
  propLogic23 _ _ _ Shared00.fact329 Shared03.fact482 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1052 : ¬(T1Space (sp57)) :=
  propLogic17 _ _ _ Shared03.fact485 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1053 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic17 _ _ _ Shared03.fact509 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1054 : ¬(T2Space (sp57)) :=
  propLogic17 _ _ _ Shared03.fact518 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1055 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic17 _ _ _ Shared03.fact465 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1056 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic17 _ _ _ Shared03.fact479 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1057 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic17 _ _ _ Shared03.fact480 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1058 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic22 _ _ _ Shared00.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1059 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic17 _ _ _ Shared03.fact505 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1060 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic22 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1061 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic22 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1062 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic23 _ _ _ Shared03.fact653 Shared03.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1063 : ¬(CompactSpace (sp57)) :=
  propLogic22 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1064 : LocallyCompactSpace (sp57) :=
  propLogic23 _ _ _ Shared03.fact650 Shared03.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1065 : PrespectralSpace (sp57) :=
  propLogic23 _ _ _ Shared03.fact651 Shared03.fact458 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1066 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic23 _ _ _ Shared00.fact335 Shared01.fact19 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1067 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic22 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1068 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic17 _ _ _ Shared03.fact526 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1069 : ¬(Finite (sp57)) :=
  propLogic17 _ _ _ Shared03.fact506 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1070 : ¬(Countable (sp57)) :=
  propLogic17 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1071 : FirstCountableTopology (sp57) :=
  propLogic23 _ _ _ Shared00.fact349 Shared03.fact468 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1072 : ¬(SecondCountableTopology (sp57)) :=
  propLogic17 _ _ _ Shared03.fact476 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1073 : BaireSpace (sp57) :=
  propLogic23 _ _ _ Shared03.fact637 Shared03.fact448 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1074 : T0Space (sp57) :=
  propLogic23 _ _ _ Shared03.fact659 Shared03.fact478 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1075 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic19 _ _ fact252 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1076 : Nonempty (sp49) := by
  have h2207 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2207
  have h2206 : Nonempty (sp49) := inferInstance
  exact h2206
private theorem fact1077 : ¬(T1Space (sp23)) :=
  have _h2208 : Nonempty (sp49) := condition1076
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1078 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2211 : Nonempty (sp49) := condition1076
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1079 : ¬(T2Space (sp23)) :=
  have _h2214 : Nonempty (sp49) := condition1076
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1080 : TopologyByExample.DSpace (sp23) :=
  propLogic25 _ _ fact256 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1081 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic19 _ _ fact257 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1082 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic19 _ _ fact258 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1083 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic15 _ _ fact259 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1084 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic30 _ _ _ fact260 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1085 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic19 _ _ fact261 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1086 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic19 _ _ fact262 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1087 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic25 _ _ fact263 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1088 : ¬(CompactSpace (sp23)) :=
  propLogic19 _ _ fact264 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1089 : LocallyCompactSpace (sp23) :=
  propLogic25 _ _ fact265 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1090 : PrespectralSpace (sp23) :=
  propLogic25 _ _ fact266 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1091 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic25 _ _ fact267 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1092 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic19 _ _ fact268 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2243 : Nonempty (sp49) := condition1076
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1094 : ¬(Finite (sp23)) :=
  propLogic19 _ _ fact270 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1095 : ¬(Countable (sp23)) :=
  propLogic19 _ _ fact271 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1096 : FirstCountableTopology (sp23) :=
  propLogic25 _ _ fact272 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1097 : ¬(SecondCountableTopology (sp23)) :=
  propLogic19 _ _ fact273 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1098 : BaireSpace (sp23) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1099 : T0Space (sp23) :=
  propLogic25 _ _ fact275 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1100 : TopologyByExample.TDSpace (sp53) :=
  propLogic25 _ _ fact300 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1101 : Nonempty (sp66) := by
  have h2261 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2261
  have h2260 : Nonempty (sp66) := inferInstance
  exact h2260
private theorem fact1102 : ¬(T1Space (sp53)) :=
  have _h2262 : Nonempty (sp66) := condition1101
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1103 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2265 : Nonempty (sp66) := condition1101
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1104 : ¬(T2Space (sp53)) :=
  have _h2268 : Nonempty (sp66) := condition1101
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1105 : TopologyByExample.DSpace (sp53) :=
  propLogic25 _ _ fact304 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1106 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic19 _ _ fact305 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1107 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic19 _ _ fact306 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1108 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic15 _ _ fact307 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1109 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic30 _ _ _ fact308 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1110 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic19 _ _ fact309 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1111 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic19 _ _ fact310 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1112 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic25 _ _ fact311 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1113 : ¬(CompactSpace (sp53)) :=
  propLogic19 _ _ fact312 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1114 : LocallyCompactSpace (sp53) :=
  propLogic25 _ _ fact313 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1115 : PrespectralSpace (sp53) :=
  propLogic25 _ _ fact314 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1116 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic25 _ _ fact315 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1117 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic19 _ _ fact316 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1118 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2297 : Nonempty (sp66) := condition1101
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1119 : ¬(Finite (sp53)) :=
  propLogic19 _ _ fact318 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1120 : ¬(Countable (sp53)) :=
  propLogic19 _ _ fact319 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1121 : FirstCountableTopology (sp53) :=
  propLogic25 _ _ fact320 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1122 : ¬(SecondCountableTopology (sp53)) :=
  propLogic19 _ _ fact321 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1123 : BaireSpace (sp53) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1124 : T0Space (sp53) :=
  propLogic25 _ _ fact323 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1125 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1126 : ¬(T1Space (sp62)) :=
  propLogic17 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1127 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1128 : ¬(T2Space (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1129 : TopologyByExample.DSpace (sp62) :=
  propLogic23 _ _ _ Shared03.fact655 Shared03.fact558 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1130 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic23 _ _ _ Shared00.fact355 Shared02.fact355 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1131 : TopologyByExample.SoberSpace (sp62) :=
  propLogic23 _ _ _ Shared00.fact353 Shared02.fact354 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1132 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic17 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic22 _ _ _ Shared00.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic22 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic22 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1136 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic23 _ _ _ Shared03.fact653 Shared03.fact554 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1137 : ¬(CompactSpace (sp62)) :=
  propLogic22 _ _ _ Shared03.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1138 : LocallyCompactSpace (sp62) :=
  propLogic23 _ _ _ Shared03.fact650 Shared03.fact553 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1139 : PrespectralSpace (sp62) :=
  propLogic23 _ _ _ Shared03.fact651 Shared03.fact548 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1140 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic23 _ _ _ Shared00.fact335 Shared03.fact957 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1141 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic22 _ _ _ Shared00.fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1142 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1143 : ¬(Finite (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1144 : ¬(Countable (sp62)) :=
  propLogic22 _ _ _ Shared00.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : FirstCountableTopology (sp62) :=
  propLogic23 _ _ _ Shared00.fact349 Shared03.fact565 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1146 : ¬(SecondCountableTopology (sp62)) :=
  propLogic22 _ _ _ Shared00.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1147 : BaireSpace (sp62) :=
  propLogic23 _ _ _ Shared03.fact637 Shared01.fact287 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1148 : T0Space (sp62) :=
  propLogic23 _ _ _ Shared03.fact659 Shared03.fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1149 : TopologyByExample.TDSpace (sp33) :=
  propLogic25 _ _ fact1051 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1150 : Nonempty (sp57) := by
  have h2363 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2363
  have h2362 : Nonempty (sp57) := inferInstance
  exact h2362
private theorem fact1151 : ¬(T1Space (sp33)) :=
  have _h2364 : Nonempty (sp57) := condition1150
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1152 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2367 : Nonempty (sp57) := condition1150
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1153 : ¬(T2Space (sp33)) :=
  have _h2370 : Nonempty (sp57) := condition1150
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1154 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic19 _ _ fact1055 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1155 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic19 _ _ fact1056 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1156 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic19 _ _ fact1057 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1157 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic19 _ _ fact1058 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1158 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic19 _ _ fact1059 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1159 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic19 _ _ fact1060 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1160 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic19 _ _ fact1061 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1161 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic25 _ _ fact1062 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1162 : CompactSpace (sp33) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1163 : LocallyCompactSpace (sp33) :=
  propLogic25 _ _ fact1064 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1164 : PrespectralSpace (sp33) :=
  propLogic25 _ _ fact1065 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1165 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic25 _ _ fact1066 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1166 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic19 _ _ fact1067 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1167 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2399 : Nonempty (sp57) := condition1150
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1168 : ¬(Finite (sp33)) :=
  propLogic19 _ _ fact1069 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1169 : ¬(Countable (sp33)) :=
  propLogic19 _ _ fact1070 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1170 : FirstCountableTopology (sp33) :=
  propLogic25 _ _ fact1071 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1171 : ¬(SecondCountableTopology (sp33)) :=
  propLogic19 _ _ fact1072 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1172 : BaireSpace (sp33) :=
  propLogic25 _ _ fact1073 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1173 : T0Space (sp33) :=
  propLogic25 _ _ fact1074 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1174 : TopologyByExample.TDSpace (sp64) :=
  propLogic25 _ _ Shared00.fact329 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OmegaOne)))
private theorem fact1175 : ¬(T1Space (sp64)) :=
  have _h2416 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact1176 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2419 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1177 : ¬(T2Space (sp64)) :=
  have _h2422 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact1178 : TopologyByExample.DSpace (sp64) :=
  propLogic25 _ _ Shared03.fact655 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1179 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic25 _ _ Shared00.fact355 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact1180 : TopologyByExample.SoberSpace (sp64) :=
  propLogic25 _ _ Shared00.fact353 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact1181 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic19 _ _ Shared00.fact328 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OmegaOne)))
private theorem fact1182 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic19 _ _ Shared00.fact351 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact1183 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic19 _ _ Shared00.fact331 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1184 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic19 _ _ Shared00.fact330 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1185 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic25 _ _ Shared03.fact653 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1186 : CompactSpace (sp64) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1187 : LocallyCompactSpace (sp64) :=
  propLogic25 _ _ Shared03.fact650 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1188 : PrespectralSpace (sp64) :=
  propLogic25 _ _ Shared03.fact651 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact1189 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic25 _ _ Shared00.fact335 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact1190 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic19 _ _ Shared00.fact350 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact1191 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2451 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact1192 : ¬(Finite (sp64)) :=
  propLogic19 _ _ Shared00.fact348 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1193 : ¬(Countable (sp64)) :=
  propLogic19 _ _ Shared00.fact346 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1194 : FirstCountableTopology (sp64) :=
  propLogic25 _ _ Shared00.fact349 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1195 : ¬(SecondCountableTopology (sp64)) :=
  propLogic19 _ _ Shared00.fact352 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1196 : BaireSpace (sp64) :=
  propLogic25 _ _ Shared03.fact637 («conditional_rule.open-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact1197 : T0Space (sp64) :=
  propLogic25 _ _ Shared03.fact659 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact1198 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic19 _ _ fact324 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1199 : ¬(T1Space (sp17)) :=
  have _h2468 : Nonempty (sp42) := condition363
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1200 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2471 : Nonempty (sp42) := condition363
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1201 : ¬(T2Space (sp17)) :=
  have _h2474 : Nonempty (sp42) := condition363
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1202 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic19 _ _ fact332 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1203 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic19 _ _ fact334 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1204 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic19 _ _ fact336 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1205 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic15 _ _ fact337 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1206 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic30 _ _ _ fact338 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1207 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic19 _ _ fact339 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1208 : TopologyByExample.CSpace (sp17) :=
  propLogic25 _ _ fact341 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1209 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic25 _ _ fact343 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1210 : ¬(CompactSpace (sp17)) :=
  propLogic19 _ _ fact344 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1211 : LocallyCompactSpace (sp17) :=
  propLogic25 _ _ fact346 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1212 : ¬(PrespectralSpace (sp17)) :=
  propLogic19 _ _ fact347 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1213 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic25 _ _ fact348 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1214 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic19 _ _ fact349 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1215 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2503 : Nonempty (sp42) := condition363
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1216 : ¬(Finite (sp17)) :=
  propLogic19 _ _ fact353 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1217 : ¬(Countable (sp17)) :=
  propLogic19 _ _ fact354 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1218 : FirstCountableTopology (sp17) :=
  propLogic25 _ _ fact356 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1219 : SecondCountableTopology (sp17) :=
  propLogic25 _ _ fact358 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1220 : BaireSpace (sp17) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1221 : T0Space (sp17) :=
  propLogic25 _ _ fact360 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1222 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic22 _ _ _ Shared03.fact702 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1223 : ¬(T1Space (sp35)) :=
  propLogic17 _ _ _ fact326 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1224 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic17 _ _ _ fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1225 : ¬(T2Space (sp35)) :=
  propLogic17 _ _ _ fact330 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1226 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1227 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic17 _ _ _ fact333 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1228 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic17 _ _ _ fact335 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1229 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic22 _ _ _ Shared03.fact664 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1230 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1231 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic22 _ _ _ Shared03.fact669 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1232 : TopologyByExample.CSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact673 fact340 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1233 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact691 fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1234 : CompactSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact686 fact439 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1235 : LocallyCompactSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact674 fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1236 : ¬(PrespectralSpace (sp35)) :=
  propLogic22 _ _ _ Shared03.fact668 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1237 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact927 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1238 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic22 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1239 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic17 _ _ _ fact350 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1240 : ¬(Finite (sp35)) :=
  propLogic17 _ _ _ fact352 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1241 : ¬(Countable (sp35)) :=
  propLogic22 _ _ _ Shared03.fact663 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1242 : FirstCountableTopology (sp35) :=
  propLogic23 _ _ _ Shared03.fact696 fact355 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1243 : SecondCountableTopology (sp35) :=
  propLogic23 _ _ _ Shared03.fact662 fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1244 : BaireSpace (sp63) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact1245 : BaireSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact922 fact1244 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1246 : T0Space (sp35) :=
  propLogic23 _ _ _ Shared03.fact661 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1247 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic22 _ _ _ Shared03.fact1076 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1248 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic17 _ _ _ fact1247 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1249 : ¬(T1Space (sp9)) :=
  propLogic22 _ _ _ Shared03.fact993 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1250 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic22 _ _ _ Shared03.fact979 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1251 : ¬(T2Space (sp9)) :=
  propLogic22 _ _ _ Shared03.fact998 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1252 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1253 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic17 _ _ _ fact1252 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1254 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic17 _ _ _ fact333 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1255 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic17 _ _ _ fact1254 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1256 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic17 _ _ _ fact335 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1257 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic17 _ _ _ fact1256 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1258 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic22 _ _ _ Shared03.fact1032 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1259 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic17 _ _ _ fact1258 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1260 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1261 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic17 _ _ _ fact1260 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1262 : TopologyByExample.BSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact1037 fact400 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1263 : TopologyByExample.BSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact953 fact1262 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1264 : TopologyByExample.CSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact1038 fact340 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1265 : TopologyByExample.CSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact955 fact1264 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1266 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact1052 fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1267 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact967 fact1266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1268 : ¬(CompactSpace (sp9)) :=
  propLogic22 _ _ _ Shared03.fact962 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1269 : LocallyCompactSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact1039 fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1270 : LocallyCompactSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact966 fact1269 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1271 : PrespectralSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact1049 fact410 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1272 : PrespectralSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact964 fact1271 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic23 _ _ _ Shared01.fact784 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1274 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact958 fact1273 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1275 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic22 _ _ _ Shared03.fact982 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1276 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic22 _ _ _ Shared03.fact978 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1277 : ¬(Finite (sp9)) :=
  propLogic22 _ _ _ Shared03.fact971 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1278 : ¬(Countable (sp39)) :=
  propLogic22 _ _ _ Shared03.fact1031 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1279 : ¬(Countable (sp9)) :=
  propLogic17 _ _ _ fact1278 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1280 : FirstCountableTopology (sp39) :=
  propLogic23 _ _ _ Shared03.fact1060 fact355 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1281 : FirstCountableTopology (sp9) :=
  propLogic23 _ _ _ Shared03.fact973 fact1280 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1282 : SecondCountableTopology (sp39) :=
  propLogic23 _ _ _ Shared03.fact1030 fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1283 : SecondCountableTopology (sp9) :=
  propLogic23 _ _ _ Shared03.fact984 fact1282 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1284 : BaireSpace (sp39) :=
  propLogic23 _ _ _ Shared00.fact501 fact1244 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1285 : BaireSpace (sp9) :=
  propLogic23 _ _ _ Shared02.fact90 fact1284 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1286 : T0Space (sp39) :=
  propLogic23 _ _ _ Shared03.fact1029 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1287 : T0Space (sp9) :=
  propLogic23 _ _ _ Shared03.fact988 fact1286 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1288 : ¬(T1Space (sp39)) :=
  propLogic17 _ _ _ fact326 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1289 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic17 _ _ _ fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1290 : ¬(T2Space (sp39)) :=
  propLogic17 _ _ _ fact330 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1291 : CompactSpace (sp39) :=
  propLogic23 _ _ _ Shared02.fact666 fact439 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1292 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic22 _ _ _ Shared00.fact512 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1293 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic17 _ _ _ fact350 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1294 : ¬(Finite (sp39)) :=
  propLogic17 _ _ _ fact352 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp63)))
private theorem fact1295 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic19 _ _ fact453 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1296 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2669 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1297 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2668 : Nonempty (CofiniteTopology ℕ) := condition652
  let : Nonempty (CofiniteTopology ℕ) := h2668
  have h2670 : Nonempty TopologyByExample.NatTopScottSpace := condition1296
  let : Nonempty TopologyByExample.NatTopScottSpace := h2670
  have h2667 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1298 : Nonempty (sp8) := by
  have h2671 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1297
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2671
  have h2666 : Nonempty (sp8) := inferInstance
  exact h2666
private theorem fact1299 : ¬(T1Space (sp1)) :=
  have _h2672 : Nonempty (sp8) := condition1298
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1300 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h2675 : Nonempty (sp8) := condition1298
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1301 : ¬(T2Space (sp1)) :=
  have _h2678 : Nonempty (sp8) := condition1298
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1302 : TopologyByExample.DSpace (sp1) :=
  propLogic25 _ _ fact457 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1303 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic19 _ _ fact458 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1304 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic19 _ _ fact459 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1305 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic15 _ _ fact460 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1306 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic30 _ _ _ fact461 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1307 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic19 _ _ fact462 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1308 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic19 _ _ fact463 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1309 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic25 _ _ fact464 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1310 : ¬(CompactSpace (sp1)) :=
  propLogic19 _ _ fact465 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1311 : LocallyCompactSpace (sp1) :=
  propLogic25 _ _ fact466 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1312 : PrespectralSpace (sp1) :=
  propLogic25 _ _ fact467 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1313 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic19 _ _ fact468 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1314 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic19 _ _ fact469 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1315 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h2707 : Nonempty (sp8) := condition1298
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1316 : ¬(Finite (sp1)) :=
  propLogic19 _ _ fact471 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1317 : Countable (sp1) :=
  propLogic25 _ _ fact472 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1318 : FirstCountableTopology (sp1) :=
  propLogic25 _ _ fact473 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1319 : SecondCountableTopology (sp1) :=
  propLogic25 _ _ fact474 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1320 : BaireSpace (sp1) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1321 : T0Space (sp1) :=
  propLogic25 _ _ fact476 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1322 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic22 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1323 : ¬(T1Space (sp6)) :=
  propLogic22 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1324 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1325 : ¬(T2Space (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1326 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic17 _ _ _ Shared00.fact950 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1327 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic17 _ _ _ Shared00.fact967 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1328 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic17 _ _ _ Shared00.fact961 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1329 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic22 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1330 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact1016 Shared00.fact959 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1331 : TopologyByExample.BSpace (sp25) :=
  propLogic24 _ _ _ Shared02.fact188 fact514 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1332 : TopologyByExample.BSpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact547 fact1331 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1333 : TopologyByExample.CSpace (sp25) :=
  propLogic24 _ _ _ Shared02.fact190 Shared00.fact745 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1334 : TopologyByExample.CSpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact552 fact1333 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1335 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact554 Shared00.fact948 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1336 : ¬(CompactSpace (sp6)) :=
  propLogic17 _ _ _ Shared00.fact943 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1337 : LocallyCompactSpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact553 Shared00.fact956 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1338 : PrespectralSpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact548 Shared00.fact945 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1339 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic17 _ _ _ Shared00.fact942 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic17 _ _ _ Shared00.fact957 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1341 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1342 : ¬(Finite (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1343 : Countable (sp6) :=
  propLogic23 _ _ _ Shared03.fact556 Shared00.fact949 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1344 : FirstCountableTopology (sp6) :=
  propLogic23 _ _ _ Shared03.fact565 Shared00.fact953 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1345 : SecondCountableTopology (sp6) :=
  propLogic23 _ _ _ Shared03.fact564 Shared00.fact960 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1346 : BaireSpace (sp6) :=
  propLogic23 _ _ _ Shared01.fact287 Shared00.fact941 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1347 : T0Space (sp6) :=
  propLogic23 _ _ _ Shared03.fact576 Shared00.fact962 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1348 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1349 : ¬(T1Space (sp28)) :=
  propLogic14 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1350 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1351 : ¬(T2Space (sp28)) :=
  propLogic14 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1352 : TopologyByExample.DSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact558 Shared00.fact749 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1353 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic24 _ _ _ Shared02.fact355 Shared00.fact777 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1354 : TopologyByExample.SoberSpace (sp28) :=
  propLogic24 _ _ _ Shared02.fact354 Shared00.fact764 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1355 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic14 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1356 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact1016 Shared00.fact760 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1357 : TopologyByExample.BSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact547 fact514 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1358 : TopologyByExample.CSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact552 Shared00.fact745 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1359 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact554 Shared01.fact846 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1360 : ¬(CompactSpace (sp28)) :=
  propLogic18 _ _ _ Shared01.fact843 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1361 : LocallyCompactSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact553 Shared01.fact862 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1362 : PrespectralSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact548 Shared00.fact747 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1363 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ _ Shared01.fact840 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1364 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic18 _ _ _ Shared01.fact866 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1365 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1366 : ¬(Finite (sp28)) :=
  propLogic14 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1367 : Countable (sp28) :=
  propLogic24 _ _ _ Shared03.fact556 Shared01.fact850 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1368 : FirstCountableTopology (sp28) :=
  propLogic24 _ _ _ Shared03.fact565 Shared00.fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1369 : SecondCountableTopology (sp28) :=
  propLogic24 _ _ _ Shared03.fact564 Shared00.fact762 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1370 : BaireSpace (sp28) :=
  propLogic24 _ _ _ Shared01.fact287 Shared00.fact742 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1371 : T0Space (sp28) :=
  propLogic24 _ _ _ Shared03.fact576 Shared01.fact879 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact1372 : TopologyByExample.TDSpace (sp25) :=
  propLogic24 _ _ _ Shared02.fact207 Shared00.fact766 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1373 : AlexandrovDiscrete (sp25) :=
  propLogic24 _ _ _ Shared03.fact837 fact547 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp56)))
private theorem fact1374 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic19 _ _ fact551 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1375 : Nonempty (sp36) := by
  have h2829 : Nonempty TopologyByExample.NatTopScottSpace := condition1296
  let : Nonempty TopologyByExample.NatTopScottSpace := h2829
  have h2828 : Nonempty (sp36) := inferInstance
  exact h2828
private theorem fact1376 : ¬(T1Space (sp11)) :=
  have _h2830 : Nonempty (sp36) := condition1375
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1377 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2833 : Nonempty (sp36) := condition1375
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1378 : ¬(T2Space (sp11)) :=
  have _h2836 : Nonempty (sp36) := condition1375
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1379 : TopologyByExample.DSpace (sp11) :=
  propLogic25 _ _ fact555 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1380 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic19 _ _ fact556 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1381 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic19 _ _ fact557 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1382 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic15 _ _ fact558 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1383 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic30 _ _ _ fact559 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1384 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic19 _ _ fact560 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1385 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic19 _ _ fact561 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1386 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic25 _ _ fact562 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1387 : CompactSpace (sp11) :=
  propLogic25 _ _ fact563 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1388 : LocallyCompactSpace (sp11) :=
  propLogic25 _ _ fact564 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1389 : PrespectralSpace (sp11) :=
  propLogic25 _ _ fact565 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1390 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic19 _ _ fact566 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1391 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic19 _ _ fact567 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2865 : Nonempty (sp36) := condition1375
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1393 : ¬(Finite (sp11)) :=
  propLogic19 _ _ fact569 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1394 : Countable (sp11) :=
  propLogic25 _ _ fact570 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1395 : FirstCountableTopology (sp11) :=
  propLogic25 _ _ fact571 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1396 : SecondCountableTopology (sp11) :=
  propLogic25 _ _ fact572 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1397 : BaireSpace (sp11) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1398 : T0Space (sp11) :=
  propLogic25 _ _ fact574 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1399 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic17 _ _ _ Shared02.fact604 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact862 Shared02.fact635 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : TopologyByExample.BSpace (sp31) :=
  propLogic23 _ _ _ Shared02.fact188 Shared02.fact607 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : TopologyByExample.CSpace (sp31) :=
  propLogic23 _ _ _ Shared02.fact190 Shared02.fact612 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact839 Shared02.fact621 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : CompactSpace (sp31) :=
  propLogic23 _ _ _ Shared02.fact193 Shared02.fact616 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : LocallyCompactSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact838 Shared02.fact632 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : PrespectralSpace (sp31) :=
  propLogic23 _ _ _ Shared02.fact194 Shared02.fact618 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic17 _ _ _ Shared02.fact634 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : ¬(Finite (sp31)) :=
  propLogic22 _ _ _ Shared03.fact847 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : TopologyByExample.TDSpace (sp59) :=
  propLogic23 _ _ _ Shared01.fact350 Shared02.fact207 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1410 : ¬(T1Space (sp59)) :=
  propLogic17 _ _ _ Shared03.fact873 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1411 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact848 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1412 : ¬(T2Space (sp59)) :=
  propLogic17 _ _ _ Shared03.fact875 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1413 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact843 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1414 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact868 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1415 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact869 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1416 : AlexandrovDiscrete (sp59) :=
  propLogic23 _ _ _ Shared03.fact679 Shared03.fact837 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1417 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic23 _ _ _ Shared01.fact346 Shared03.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1418 : TopologyByExample.BSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact680 Shared02.fact188 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1419 : TopologyByExample.CSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact681 Shared02.fact190 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1420 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact690 Shared03.fact839 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1421 : CompactSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact685 Shared02.fact193 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1422 : LocallyCompactSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact689 Shared03.fact838 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1423 : PrespectralSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact1048 Shared02.fact194 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1424 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact683 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1425 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic22 _ _ _ Shared03.fact699 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1426 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic17 _ _ _ Shared03.fact879 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1427 : ¬(Finite (sp59)) :=
  propLogic17 _ _ _ Shared03.fact847 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1428 : Countable (sp59) :=
  propLogic23 _ _ _ Shared03.fact1068 Shared02.fact197 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1429 : FirstCountableTopology (sp59) :=
  propLogic23 _ _ _ Shared03.fact695 Shared02.fact200 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1430 : SecondCountableTopology (sp59) :=
  propLogic23 _ _ _ Shared03.fact1069 Shared02.fact203 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1431 : BaireSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact672 Shared03.fact827 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1432 : T0Space (sp59) :=
  propLogic23 _ _ _ Shared03.fact704 Shared03.fact867 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1433 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1434 : ¬(T1Space (sp12)) :=
  propLogic14 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1435 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1436 : ¬(T2Space (sp12)) :=
  propLogic14 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1437 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1438 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic18 _ _ _ fact1437 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1439 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic17 _ _ _ fact333 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1440 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ _ fact1439 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1441 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic17 _ _ _ fact335 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1442 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ _ fact1441 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic14 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1445 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic18 _ _ _ fact1444 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1446 : TopologyByExample.BSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact953 fact400 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1447 : TopologyByExample.BSpace (sp12) :=
  propLogic24 _ _ _ Shared03.fact547 fact1446 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1448 : TopologyByExample.CSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact955 fact340 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1449 : TopologyByExample.CSpace (sp12) :=
  propLogic24 _ _ _ Shared03.fact552 fact1448 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1450 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact967 fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1451 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic24 _ _ _ Shared03.fact554 fact1450 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1452 : ¬(CompactSpace (sp43)) :=
  propLogic22 _ _ _ Shared03.fact962 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1453 : ¬(CompactSpace (sp12)) :=
  propLogic18 _ _ _ fact1452 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1454 : LocallyCompactSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact966 fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1455 : LocallyCompactSpace (sp12) :=
  propLogic24 _ _ _ Shared03.fact553 fact1454 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1456 : PrespectralSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact964 fact410 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1457 : PrespectralSpace (sp12) :=
  propLogic24 _ _ _ Shared03.fact548 fact1456 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1458 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact958 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1459 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic24 _ _ _ Shared03.fact957 fact1458 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1460 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic22 _ _ _ Shared03.fact982 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic18 _ _ _ fact1460 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1463 : ¬(Finite (sp12)) :=
  propLogic14 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1464 : Countable (sp43) :=
  propLogic23 _ _ _ Shared03.fact969 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1465 : Countable (sp12) :=
  propLogic24 _ _ _ Shared03.fact556 fact1464 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1466 : FirstCountableTopology (sp43) :=
  propLogic23 _ _ _ Shared03.fact973 fact355 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1467 : FirstCountableTopology (sp12) :=
  propLogic24 _ _ _ Shared03.fact565 fact1466 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1468 : SecondCountableTopology (sp43) :=
  propLogic23 _ _ _ Shared03.fact984 fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1469 : SecondCountableTopology (sp12) :=
  propLogic24 _ _ _ Shared03.fact564 fact1468 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1470 : BaireSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact90 fact1244 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1471 : BaireSpace (sp12) :=
  propLogic24 _ _ _ Shared01.fact287 fact1470 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1472 : T0Space (sp43) :=
  propLogic23 _ _ _ Shared03.fact988 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1473 : T0Space (sp12) :=
  propLogic24 _ _ _ Shared03.fact576 fact1472 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1474 : TopologyByExample.TDSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact118 fact600 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1475 : ¬(T1Space (sp43)) :=
  propLogic22 _ _ _ Shared03.fact993 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic22 _ _ _ Shared03.fact979 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1477 : ¬(T2Space (sp43)) :=
  propLogic22 _ _ _ Shared03.fact998 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1478 : AlexandrovDiscrete (sp43) :=
  propLogic23 _ _ _ Shared03.fact952 fact609 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1479 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic22 _ _ _ Shared03.fact978 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1480 : ¬(Finite (sp43)) :=
  propLogic22 _ _ _ Shared03.fact971 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1481 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic19 _ _ fact628 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1482 : Nonempty (sp46) := by
  have h3047 : Nonempty TopologyByExample.NatTopScottSpace := condition1296
  let : Nonempty TopologyByExample.NatTopScottSpace := h3047
  have h3046 : Nonempty (sp46) := inferInstance
  exact h3046
private theorem fact1483 : ¬(T1Space (sp21)) :=
  have _h3048 : Nonempty (sp46) := condition1482
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1484 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3051 : Nonempty (sp46) := condition1482
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1485 : ¬(T2Space (sp21)) :=
  have _h3054 : Nonempty (sp46) := condition1482
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1486 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic19 _ _ fact632 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1487 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic19 _ _ fact633 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1488 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic19 _ _ fact634 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1489 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic15 _ _ fact635 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1490 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic30 _ _ _ fact636 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1491 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic19 _ _ fact637 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1492 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic19 _ _ fact638 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1493 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic25 _ _ fact639 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1494 : CompactSpace (sp21) :=
  propLogic25 _ _ fact640 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1495 : LocallyCompactSpace (sp21) :=
  propLogic25 _ _ fact641 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1496 : PrespectralSpace (sp21) :=
  propLogic25 _ _ fact642 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1497 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic25 _ _ fact643 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1498 : TopologicalSpace.NoetherianSpace (sp21) :=
  propLogic25 _ _ fact644 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1499 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3083 : Nonempty (sp46) := condition1482
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1500 : ¬(Finite (sp21)) :=
  propLogic19 _ _ fact646 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1501 : Countable (sp21) :=
  propLogic25 _ _ fact647 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1502 : FirstCountableTopology (sp21) :=
  propLogic25 _ _ fact648 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1503 : SecondCountableTopology (sp21) :=
  propLogic25 _ _ fact649 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1504 : BaireSpace (sp21) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1505 : T0Space (sp21) :=
  propLogic25 _ _ fact651 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1506 : TopologyByExample.TDSpace (sp50) :=
  propLogic25 _ _ Shared02.fact476 («conditional_rule.closed-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1507 : Nonempty (sp65) := by
  have h3101 : Nonempty (CofiniteTopology ℕ) := condition652
  let : Nonempty (CofiniteTopology ℕ) := h3101
  have h3102 : Nonempty TopologyByExample.NatUpperSpace := condition325
  let : Nonempty TopologyByExample.NatUpperSpace := h3102
  have h3100 : Nonempty (sp65) := inferInstance
  exact h3100
private theorem fact1508 : ¬(T1Space (sp50)) :=
  have _h3103 : Nonempty (sp65) := condition1507
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1509 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3106 : Nonempty (sp65) := condition1507
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1510 : ¬(T2Space (sp50)) :=
  have _h3109 : Nonempty (sp65) := condition1507
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1511 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic19 _ _ Shared02.fact469 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1512 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic19 _ _ Shared02.fact478 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1513 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic19 _ _ Shared02.fact475 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1514 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic15 _ _ Shared02.fact457 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1515 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic30 _ _ _ Shared02.fact473 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1516 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic19 _ _ Shared02.fact460 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1517 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic19 _ _ Shared02.fact462 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1518 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic25 _ _ Shared02.fact467 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1519 : CompactSpace (sp50) :=
  propLogic25 _ _ Shared02.fact465 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1520 : LocallyCompactSpace (sp50) :=
  propLogic25 _ _ Shared02.fact471 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1521 : PrespectralSpace (sp50) :=
  propLogic25 _ _ Shared02.fact466 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1522 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic25 _ _ Shared02.fact464 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1523 : TopologicalSpace.NoetherianSpace (sp50) :=
  propLogic25 _ _ Shared02.fact463 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1524 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3138 : Nonempty (sp65) := condition1507
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1525 : ¬(Finite (sp50)) :=
  propLogic19 _ _ fact657 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1526 : Countable (sp50) :=
  propLogic25 _ _ Shared02.fact468 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1527 : FirstCountableTopology (sp50) :=
  propLogic25 _ _ Shared02.fact470 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1528 : SecondCountableTopology (sp50) :=
  propLogic25 _ _ Shared02.fact474 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1529 : BaireSpace (sp50) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1530 : T0Space (sp50) :=
  propLogic25 _ _ Shared02.fact477 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1531 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1532 : ¬(T1Space (sp41)) :=
  propLogic22 _ _ _ Shared03.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1533 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact1013 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1534 : ¬(T2Space (sp41)) :=
  propLogic22 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1535 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1536 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic17 _ _ _ fact333 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1537 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic17 _ _ _ fact335 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1538 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic22 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1539 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1540 : TopologyByExample.BSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact547 fact400 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1541 : TopologyByExample.CSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact552 fact340 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1542 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact554 fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1543 : CompactSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact544 fact439 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1544 : LocallyCompactSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact553 fact345 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1545 : PrespectralSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact548 fact410 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1546 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact957 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1547 : TopologicalSpace.NoetherianSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact540 fact674 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1548 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact1027 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1549 : ¬(Finite (sp41)) :=
  propLogic22 _ _ _ Shared03.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1550 : Countable (sp41) :=
  propLogic23 _ _ _ Shared03.fact556 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1551 : FirstCountableTopology (sp41) :=
  propLogic23 _ _ _ Shared03.fact565 fact355 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1552 : SecondCountableTopology (sp41) :=
  propLogic23 _ _ _ Shared03.fact564 fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1553 : BaireSpace (sp41) :=
  propLogic23 _ _ _ Shared01.fact287 fact1244 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1554 : T0Space (sp41) :=
  propLogic23 _ _ _ Shared03.fact576 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
-- 10001000000101100000000: sum(omega-one, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (26641 : Nat).testBit i.val) :=
  Core.mk_realises 26641 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_false fact12) (dec_true fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact23, realises46⟩
-- 11001000000101100000000: sum(omega-one, product(almost-disjoint-noetherian-nat, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (26643 : Nat).testBit i.val) :=
  Core.mk_realises 26643 (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_false fact36) (dec_true fact37) (dec_true fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26643 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact47, realises47⟩
-- 10000000000101110000000: sum(omega-one, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (59393 : Nat).testBit i.val) :=
  Core.mk_realises 59393 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59393 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact71, realises107⟩
-- 10001000000101110000000: sum(omega-one, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (59409 : Nat).testBit i.val) :=
  Core.mk_realises 59409 (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_true fact83) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact95, realises109⟩
-- 11001000000101110000000: sum(omega-one, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (59411 : Nat).testBit i.val) :=
  Core.mk_realises 59411 (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59411 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact119, realises110⟩
-- 00000000000000010001000: sum(johnstone-dcpo, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact120, fact121, fact122, fact123, fact125, fact126, fact127, fact128, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact138, fact139, fact140, fact141, fact143, fact144, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (557056 : Nat).testBit i.val) :=
  Core.mk_realises 557056 (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact148, realises166⟩
-- 00000000000010010001000: open-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact149, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (561152 : Nat).testBit i.val) :=
  Core.mk_realises 561152 (dec_false fact149) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact174, realises182⟩
-- 10000000000101100000100: sum(omega-one, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness244 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises244 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1075201 : Nat).testBit i.val) :=
  Core.mk_realises 1075201 (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_true fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075201 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact198, realises244⟩
-- 00001000000101100000100: sum(product(omega-one, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness245 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact221, fact223, fact225, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises245 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1075216 : Nat).testBit i.val) :=
  Core.mk_realises 1075216 (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact221) (dec_true fact223) (dec_false fact225) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow245 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075216 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact227, realises245⟩
-- 11001000000101100000100: sum(omega-one, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness247 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises247 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1075219 : Nat).testBit i.val) :=
  Core.mk_realises 1075219 (dec_true fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow247 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075219 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact251, realises247⟩
-- 00001000000101110000100: sum(omega-one, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness297 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises297 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  Core.mk_realises 1107984 (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow297 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact275, realises297⟩
-- 10001000000101110000100: sum(omega-one, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness298 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises298 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  Core.mk_realises 1107985 (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow298 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact299, realises298⟩
-- 11001000000101110000100: sum(omega-one, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness299 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises299 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  Core.mk_realises 1107987 (dec_true fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow299 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)), inferInstance, fact323, realises299⟩
-- 00000000001101010000110: sum(real-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness393 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact324, fact327, fact329, fact331, fact332, fact334, fact336, fact337, fact338, fact339, fact341, fact343, fact344, fact346, fact347, fact348, fact349, fact351, fact353, fact354, fact356, fact358, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises393 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  Core.mk_realises 3189760 (dec_false fact324) (dec_false fact327) (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_false fact334) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact341) (dec_true fact343) (dec_false fact344) (dec_true fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact351) (dec_false fact353) (dec_false fact354) (dec_true fact356) (dec_true fact358) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow393 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact360, realises393⟩
-- 00000000001111010000110: open-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness401 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact361, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises401 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  Core.mk_realises 3193856 (dec_false fact361) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_false fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_false fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow401 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact386, realises401⟩
-- 00000000011101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness409 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact387, fact388, fact389, fact390, fact392, fact394, fact396, fact397, fact399, fact402, fact404, fact406, fact407, fact409, fact412, fact414, fact415, fact416, fact417, fact418, fact420, fact422, fact424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises409 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  Core.mk_realises 3206656 (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact392) (dec_false fact394) (dec_false fact396) (dec_false fact397) (dec_false fact399) (dec_true fact402) (dec_true fact404) (dec_true fact406) (dec_false fact407) (dec_true fact409) (dec_true fact412) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact420) (dec_true fact422) (dec_false fact424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow409 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact426, realises409⟩
-- 00000000011111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness417 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises417 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  Core.mk_realises 3210752 (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_true fact438) (dec_true fact441) (dec_true fact442) (dec_true fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_true fact450) (dec_false fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow417 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact452, realises417⟩
-- 00001000000101100001110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness436 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises436 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  Core.mk_realises 3696656 (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_true fact466) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_false fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow436 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact476, realises436⟩
-- 10001000000101100001110: sum(khalimsky-line, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness437 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises437 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  Core.mk_realises 3696657 (dec_true fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_false fact489) (dec_true fact490) (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_true fact497) (dec_true fact498) (dec_false fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow437 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact500, realises437⟩
-- 00000000111101100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness442 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact501, fact502, fact503, fact504, fact506, fact508, fact510, fact511, fact513, fact516, fact518, fact520, fact522, fact524, fact526, fact528, fact530, fact531, fact532, fact534, fact536, fact538, fact540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises442 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  Core.mk_realises 3698432 (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact506) (dec_false fact508) (dec_false fact510) (dec_false fact511) (dec_true fact513) (dec_true fact516) (dec_true fact518) (dec_true fact520) (dec_false fact522) (dec_true fact524) (dec_true fact526) (dec_false fact528) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact534) (dec_true fact536) (dec_true fact538) (dec_false fact540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow442 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact542, realises442⟩
-- 10000001111101100001110: sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness443 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact543, fact544, fact545, fact546, fact505, fact507, fact509, fact548, fact512, fact515, fact517, fact519, fact521, fact523, fact525, fact527, fact529, fact549, fact550, fact533, fact535, fact537, fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises443 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  Core.mk_realises 3698561 (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact505) (dec_false fact507) (dec_false fact509) (dec_true fact548) (dec_true fact512) (dec_true fact515) (dec_true fact517) (dec_true fact519) (dec_false fact521) (dec_true fact523) (dec_true fact525) (dec_false fact527) (dec_false fact529) (dec_false fact549) (dec_false fact550) (dec_true fact533) (dec_true fact535) (dec_true fact537) (dec_false fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow443 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact541, realises443⟩
-- 00001000000111100001110: sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness446 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises446 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  Core.mk_realises 3700752 (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_true fact563) (dec_true fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_true fact571) (dec_true fact572) (dec_false fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow446 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact574, realises446⟩
-- 10001000000111100001110: product(cofinite-naturals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness447 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared00.fact668, Shared00.fact671, Shared00.fact660, Shared00.fact673, Shared00.fact651, Shared00.fact674, Shared00.fact667, Shared00.fact627, Shared00.fact665, Shared00.fact634, Shared00.fact640, Shared00.fact649, Shared00.fact643, Shared00.fact661, Shared00.fact646, Shared00.fact641, Shared00.fact662, Shared00.fact677, Shared00.fact655, Shared00.fact650, Shared00.fact658, Shared00.fact666, Shared00.fact639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises447 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  Core.mk_realises 3700753 (dec_true Shared00.fact668) (dec_false Shared00.fact671) (dec_false Shared00.fact660) (dec_false Shared00.fact673) (dec_true Shared00.fact651) (dec_false Shared00.fact674) (dec_false Shared00.fact667) (dec_false Shared00.fact627) (dec_false Shared00.fact665) (dec_false Shared00.fact634) (dec_false Shared00.fact640) (dec_true Shared00.fact649) (dec_true Shared00.fact643) (dec_true Shared00.fact661) (dec_true Shared00.fact646) (dec_false Shared00.fact641) (dec_false Shared00.fact662) (dec_false Shared00.fact677) (dec_false Shared00.fact655) (dec_true Shared00.fact650) (dec_true Shared00.fact658) (dec_true Shared00.fact666) (dec_false Shared00.fact639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow447 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared00.fact670, realises447⟩
-- 00000000011101110001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness474 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact595, fact596, fact597, fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises474 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  Core.mk_realises 3730944 (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_true fact585) (dec_true fact586) (dec_false fact587) (dec_true fact588) (dec_true fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact595) (dec_true fact596) (dec_true fact597) (dec_false fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow474 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact599, realises474⟩
-- 10000001011101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness475 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises475 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  Core.mk_realises 3731073 (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_true fact611) (dec_false fact612) (dec_true fact613) (dec_true fact614) (dec_true fact615) (dec_false fact616) (dec_true fact617) (dec_true fact618) (dec_true fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_true fact623) (dec_true fact624) (dec_true fact625) (dec_false fact626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow475 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact627, realises475⟩
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_true fact640) (dec_true fact641) (dec_true fact642) (dec_true fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_true fact647) (dec_true fact648) (dec_true fact649) (dec_false fact650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact651, realises488⟩
-- 10000000000111111001110: product(cofinite-naturals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness489 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact476, fact653, fact654, fact655, Shared02.fact469, Shared02.fact478, Shared02.fact475, Shared02.fact457, Shared02.fact473, Shared02.fact460, Shared02.fact462, Shared02.fact467, Shared02.fact465, Shared02.fact471, Shared02.fact466, Shared02.fact464, Shared02.fact463, fact656, fact657, Shared02.fact468, Shared02.fact470, Shared02.fact474, Shared02.fact461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises489 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  Core.mk_realises 3799041 (dec_true Shared02.fact476) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false Shared02.fact469) (dec_false Shared02.fact478) (dec_false Shared02.fact475) (dec_false Shared02.fact457) (dec_false Shared02.fact473) (dec_false Shared02.fact460) (dec_false Shared02.fact462) (dec_true Shared02.fact467) (dec_true Shared02.fact465) (dec_true Shared02.fact471) (dec_true Shared02.fact466) (dec_true Shared02.fact464) (dec_true Shared02.fact463) (dec_false fact656) (dec_false fact657) (dec_true Shared02.fact468) (dec_true Shared02.fact470) (dec_true Shared02.fact474) (dec_false Shared02.fact461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow489 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact477, realises489⟩
-- 00000000011111111001110: sum(nat-top-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness494 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact676, fact677, fact678, fact679, fact680, fact681, fact682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises494 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  Core.mk_realises 3800576 (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_true fact668) (dec_true fact669) (dec_true fact670) (dec_true fact671) (dec_true fact672) (dec_true fact673) (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_true fact680) (dec_true fact681) (dec_false fact682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow494 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact683, realises494⟩
-- 10000001011111111001110: sum(nat-upper-alexandrov, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness495 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact601, fact684, fact685, fact686, fact391, fact393, fact395, fact610, fact398, fact401, fact403, fact405, fact440, fact408, fact411, fact413, fact675, fact687, fact688, fact594, fact419, fact421, fact423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises495 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  Core.mk_realises 3800705 (dec_true fact601) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact391) (dec_false fact393) (dec_false fact395) (dec_true fact610) (dec_false fact398) (dec_true fact401) (dec_true fact403) (dec_true fact405) (dec_true fact440) (dec_true fact408) (dec_true fact411) (dec_true fact413) (dec_true fact675) (dec_false fact687) (dec_false fact688) (dec_true fact594) (dec_true fact419) (dec_true fact421) (dec_false fact423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow495 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact425, realises495⟩
-- 00000000111111111001110: sum(nat-top-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness496 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact1020, Shared03.fact1022, Shared03.fact1014, Shared03.fact1024, Shared03.fact1010, Shared03.fact1025, Shared03.fact1019, Shared03.fact1001, Shared03.fact1017, Shared03.fact1002, Shared03.fact1004, Shared03.fact1008, Shared03.fact1006, Shared03.fact1015, Shared03.fact1007, Shared03.fact1005, fact689, Shared03.fact1028, fact690, Shared03.fact1009, Shared03.fact1011, Shared03.fact1018, Shared03.fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises496 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  Core.mk_realises 3800832 (dec_false Shared03.fact1020) (dec_false Shared03.fact1022) (dec_false Shared03.fact1014) (dec_false Shared03.fact1024) (dec_false Shared03.fact1010) (dec_false Shared03.fact1025) (dec_false Shared03.fact1019) (dec_false Shared03.fact1001) (dec_true Shared03.fact1017) (dec_true Shared03.fact1002) (dec_true Shared03.fact1004) (dec_true Shared03.fact1008) (dec_true Shared03.fact1006) (dec_true Shared03.fact1015) (dec_true Shared03.fact1007) (dec_true Shared03.fact1005) (dec_true fact689) (dec_false Shared03.fact1028) (dec_false fact690) (dec_true Shared03.fact1009) (dec_true Shared03.fact1011) (dec_true Shared03.fact1018) (dec_false Shared03.fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow496 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1021, realises496⟩
-- 10000001111111111001110: nat-upper-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness497 : (TopologyByExample.TDSpace TopologyByExample.NatUpperSpace) ∧ (¬(T1Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace)) ∧ (¬(T2Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace) ∧ (CompactSpace TopologyByExample.NatUpperSpace) ∧ (LocallyCompactSpace TopologyByExample.NatUpperSpace) ∧ (PrespectralSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace)) ∧ (¬(Finite TopologyByExample.NatUpperSpace)) ∧ (Countable TopologyByExample.NatUpperSpace) ∧ (FirstCountableTopology TopologyByExample.NatUpperSpace) ∧ (SecondCountableTopology TopologyByExample.NatUpperSpace) ∧ (¬(BaireSpace TopologyByExample.NatUpperSpace)) := ⟨Shared03.fact286, Shared03.fact287, Shared03.fact280, Shared03.fact288, Shared03.fact277, Shared03.fact284, Shared03.fact285, Shared03.fact266, Shared03.fact281, Shared03.fact267, Shared03.fact269, Shared03.fact275, Shared03.fact272, Shared03.fact274, Shared03.fact273, Shared03.fact271, Shared03.fact270, Shared03.fact290, Shared03.fact278, Shared03.fact276, Shared03.fact279, Shared03.fact282, Shared03.fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises497 : Core.studyRow (TopologyByExample.NatUpperSpace) = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  Core.mk_realises 3800961 (dec_true Shared03.fact286) (dec_false Shared03.fact287) (dec_false Shared03.fact280) (dec_false Shared03.fact288) (dec_false Shared03.fact277) (dec_false Shared03.fact284) (dec_false Shared03.fact285) (dec_true Shared03.fact266) (dec_true Shared03.fact281) (dec_true Shared03.fact267) (dec_true Shared03.fact269) (dec_true Shared03.fact275) (dec_true Shared03.fact272) (dec_true Shared03.fact274) (dec_true Shared03.fact273) (dec_true Shared03.fact271) (dec_true Shared03.fact270) (dec_false Shared03.fact290) (dec_false Shared03.fact278) (dec_true Shared03.fact276) (dec_true Shared03.fact279) (dec_true Shared03.fact282) (dec_false Shared03.fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow497 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact283, realises497⟩
-- 00001000000101100000001: sum(product(cofinite-reals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness554 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises554 : Core.studyRow (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  Core.mk_realises 4220944 (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_false fact703) (dec_true fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow554 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact714, realises554⟩
-- 10001000000101100000001: sum(omega-one, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness555 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises555 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  Core.mk_realises 4220945 (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact726) (dec_false fact727) (dec_true fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow555 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact738, realises555⟩
-- 11001000000101100000001: sum(omega-one, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness556 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises556 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  Core.mk_realises 4220947 (dec_true fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_true fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow556 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact762, realises556⟩
-- 10000000000101110000001: closed-extension(sum(omega-one, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness636 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact763, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises636 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  Core.mk_realises 4253697 (dec_true fact763) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_false fact776) (dec_true fact777) (dec_true fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow636 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact787, realises636⟩
-- 00001000000101110000001: sum(omega-one, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness637 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises637 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  Core.mk_realises 4253712 (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_true fact801) (dec_true fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow637 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact811, realises637⟩
-- 10001000000101110000001: sum(omega-one, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness638 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises638 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  Core.mk_realises 4253713 (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_true fact825) (dec_true fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow638 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact835, realises638⟩
-- 11001000000101110000001: sum(omega-one, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness639 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) := ⟨fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises639 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  Core.mk_realises 4253715 (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_true fact849) (dec_true fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow639 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)), inferInstance, fact859, realises639⟩
-- 00000000000000010001001: closed-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness703 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises703 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  Core.mk_realises 4751360 (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow703 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact883, realises703⟩
-- 00000000000010010001001: closed-extension(open-extension(sum(johnstone-dcpo, nat-upper-closed-extension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness716 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact884, fact886, fact888, fact892, fact885, fact887, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact910, fact911, fact912, fact908, fact913, fact914⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises716 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  Core.mk_realises 4755456 (dec_false fact884) (dec_false fact886) (dec_false fact888) (dec_false fact892) (dec_false fact885) (dec_false fact887) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_true fact902) (dec_false fact903) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_false fact908) (dec_false fact913) (dec_true fact914)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow716 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))), inferInstance, fact915, realises716⟩
-- 00000000000101100000101: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness780 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact926, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises780 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  Core.mk_realises 5269504 (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact926) (dec_false fact928) (dec_true fact929) (dec_false fact930) (dec_true fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_true fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow780 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact941, realises780⟩
-- 10000000000101100000101: sum(omega-one, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness781 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises781 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  Core.mk_realises 5269505 (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_false fact954) (dec_true fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_true fact964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow781 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact965, realises781⟩
-- 00001000000101100000101: closed-extension(sum(product(omega-one, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness782 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact966, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises782 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  Core.mk_realises 5269520 (dec_false fact966) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979) (dec_false fact980) (dec_true fact981) (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_true fact990)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow782 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact991, realises782⟩
-- 10001000000101100000101: closed-extension(sum(omega-one, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness783 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact992, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises783 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  Core.mk_realises 5269521 (dec_true fact992) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_true fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_true fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow783 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1016, realises783⟩
-- 11001110000101100000101: product(omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness786 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1017, fact1018, fact1019, fact1020, Shared03.fact656, fact1022, fact1021, fact1023, fact1024, fact925, fact927, Shared03.fact654, Shared03.fact642, Shared03.fact657, Shared03.fact652, Shared03.fact640, Shared03.fact658, fact1025, fact1026, fact220, fact222, fact224, Shared03.fact639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises786 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  Core.mk_realises 5269619 (dec_true fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true Shared03.fact656) (dec_true fact1022) (dec_true fact1021) (dec_false fact1023) (dec_false fact1024) (dec_false fact925) (dec_false fact927) (dec_true Shared03.fact654) (dec_false Shared03.fact642) (dec_true Shared03.fact657) (dec_true Shared03.fact652) (dec_false Shared03.fact640) (dec_false Shared03.fact658) (dec_false fact1025) (dec_false fact1026) (dec_false fact220) (dec_true fact222) (dec_false fact224) (dec_true Shared03.fact639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow786 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact660, realises786⟩
-- 00000000000101110000101: sum(omega-one, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness849 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises849 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  Core.mk_realises 5302272 (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_true fact1040) (dec_true fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_true fact1047) (dec_false fact1048) (dec_true fact1049)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow849 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1050, realises849⟩
-- 10000000000101110000101: sum(omega-one, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness850 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises850 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  Core.mk_realises 5302273 (dec_true fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_true fact1064) (dec_true fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_true fact1073)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow850 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1074, realises850⟩
-- 00001000000101110000101: closed-extension(sum(omega-one, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness851 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1075, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises851 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  Core.mk_realises 5302288 (dec_false fact1075) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_true fact1089) (dec_true fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_true fact1098)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow851 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1099, realises851⟩
-- 10001000000101110000101: closed-extension(sum(omega-one, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness852 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1100, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises852 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  Core.mk_realises 5302289 (dec_true fact1100) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_false fact1122) (dec_true fact1123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow852 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1124, realises852⟩
-- 00001110000101110000101: sum(omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness853 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises853 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  Core.mk_realises 5302384 (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_true fact1130) (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_true fact1147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow853 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1148, realises853⟩
-- 10000000000111110000101: open-extension(sum(omega-one, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness864 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1149, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises864 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  Core.mk_realises 5306369 (dec_true fact1149) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_true fact1172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow864 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1173, realises864⟩
-- 10001110000111110000101: open-extension(omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness868 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) := ⟨fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises868 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)) = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  Core.mk_realises 5306481 (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_true fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_false fact1195) (dec_true fact1196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow868 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)), inferInstance, fact1197, realises868⟩
-- 11111110000101110100101: omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness885 : (TopologyByExample.TDSpace TopologyByExample.OmegaOne) ∧ (T1Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.OmegaOne) ∧ (T2Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOne) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne) ∧ (¬(CompactSpace TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace TopologyByExample.OmegaOne) ∧ (PrespectralSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOne) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace TopologyByExample.OmegaOne) ∧ (¬(Finite TopologyByExample.OmegaOne)) ∧ (¬(Countable TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology TopologyByExample.OmegaOne) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOne)) ∧ (BaireSpace TopologyByExample.OmegaOne) := ⟨Shared00.fact329, Shared03.fact645, Shared00.fact334, Shared03.fact644, Shared03.fact655, Shared00.fact355, Shared00.fact353, Shared00.fact328, Shared00.fact351, Shared00.fact331, Shared00.fact330, Shared03.fact653, Shared03.fact641, Shared03.fact650, Shared03.fact651, Shared00.fact335, Shared00.fact350, Shared03.fact648, Shared00.fact348, Shared00.fact346, Shared00.fact349, Shared00.fact352, Shared03.fact637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises885 : Core.studyRow (TopologyByExample.OmegaOne) = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  Core.mk_realises 5433471 (dec_true Shared00.fact329) (dec_true Shared03.fact645) (dec_true Shared00.fact334) (dec_true Shared03.fact644) (dec_true Shared03.fact655) (dec_true Shared00.fact355) (dec_true Shared00.fact353) (dec_false Shared00.fact328) (dec_false Shared00.fact351) (dec_false Shared00.fact331) (dec_false Shared00.fact330) (dec_true Shared03.fact653) (dec_false Shared03.fact641) (dec_true Shared03.fact650) (dec_true Shared03.fact651) (dec_true Shared00.fact335) (dec_false Shared00.fact350) (dec_true Shared03.fact648) (dec_false Shared00.fact348) (dec_false Shared00.fact346) (dec_true Shared00.fact349) (dec_false Shared00.fact352) (dec_true Shared03.fact637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow885 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOne), inferInstance, Shared03.fact659, realises885⟩
-- 00000000001101010000111: closed-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness975 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises975 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  Core.mk_realises 7384064 (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_true fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow975 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1221, realises975⟩
-- 00000000001111010000111: sum(unit-interval-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness987 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises987 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  Core.mk_realises 7388160 (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_true fact1233) (dec_true fact1234) (dec_true fact1235) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242) (dec_true fact1243) (dec_true fact1245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow987 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1246, realises987⟩
-- 00000000011101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness998 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1248, fact1249, fact1250, fact1251, fact1253, fact1255, fact1257, fact1259, fact1261, fact1263, fact1265, fact1267, fact1268, fact1270, fact1272, fact1274, fact1275, fact1276, fact1277, fact1279, fact1281, fact1283, fact1285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises998 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  Core.mk_realises 7400960 (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1253) (dec_false fact1255) (dec_false fact1257) (dec_false fact1259) (dec_false fact1261) (dec_true fact1263) (dec_true fact1265) (dec_true fact1267) (dec_false fact1268) (dec_true fact1270) (dec_true fact1272) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1279) (dec_true fact1281) (dec_true fact1283) (dec_true fact1285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow998 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1287, realises998⟩
-- 00000000011111110000111: sum(power-nat-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1009 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1247, fact1288, fact1289, fact1290, fact1252, fact1254, fact1256, fact1258, fact1260, fact1262, fact1264, fact1266, fact1291, fact1269, fact1271, fact1273, fact1292, fact1293, fact1294, fact1278, fact1280, fact1282, fact1284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1009 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  Core.mk_realises 7405056 (dec_false fact1247) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1252) (dec_false fact1254) (dec_false fact1256) (dec_false fact1258) (dec_false fact1260) (dec_true fact1262) (dec_true fact1264) (dec_true fact1266) (dec_true fact1291) (dec_true fact1269) (dec_true fact1271) (dec_true fact1273) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1278) (dec_true fact1280) (dec_true fact1282) (dec_true fact1284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1009 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1286, realises1009⟩
-- 00001000000101100001111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1030 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1295, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1030 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  Core.mk_realises 7890960 (dec_false fact1295) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319) (dec_true fact1320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1030 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1321, realises1030⟩
-- 00000000111101100001111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1039 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1332, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1039 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  Core.mk_realises 7892736 (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_true fact1332) (dec_true fact1334) (dec_true fact1335) (dec_false fact1336) (dec_true fact1337) (dec_true fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1039 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1347, realises1039⟩
-- 00001110111101100001111: sum(nat-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1040 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1040 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  Core.mk_realises 7892848 (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_true fact1353) (dec_true fact1354) (dec_false fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_true fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1040 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1371, realises1040⟩
-- 10000001111101100001111: sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1041 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1372, Shared00.fact964, Shared00.fact955, Shared00.fact966, Shared00.fact950, Shared00.fact967, Shared00.fact961, fact1373, Shared00.fact959, fact1331, fact1333, Shared00.fact948, Shared00.fact943, Shared00.fact956, Shared00.fact945, Shared00.fact942, Shared00.fact957, Shared00.fact970, Shared00.fact952, Shared00.fact949, Shared00.fact953, Shared00.fact960, Shared00.fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1041 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  Core.mk_realises 7892865 (dec_true fact1372) (dec_false Shared00.fact964) (dec_false Shared00.fact955) (dec_false Shared00.fact966) (dec_false Shared00.fact950) (dec_false Shared00.fact967) (dec_false Shared00.fact961) (dec_true fact1373) (dec_true Shared00.fact959) (dec_true fact1331) (dec_true fact1333) (dec_true Shared00.fact948) (dec_false Shared00.fact943) (dec_true Shared00.fact956) (dec_true Shared00.fact945) (dec_false Shared00.fact942) (dec_false Shared00.fact957) (dec_false Shared00.fact970) (dec_false Shared00.fact952) (dec_true Shared00.fact949) (dec_true Shared00.fact953) (dec_true Shared00.fact960) (dec_true Shared00.fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1041 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared00.fact962, realises1041⟩
-- 10001111111101100001111: product(khalimsky-line, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1042 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared00.fact766, Shared00.fact771, Shared00.fact759, Shared00.fact776, Shared00.fact749, Shared00.fact777, Shared00.fact764, fact547, Shared00.fact760, fact514, Shared00.fact745, Shared01.fact846, Shared01.fact843, Shared01.fact862, Shared00.fact747, Shared01.fact840, Shared01.fact866, Shared00.fact778, Shared00.fact751, Shared01.fact850, Shared00.fact753, Shared00.fact762, Shared00.fact742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1042 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  Core.mk_realises 7892977 (dec_true Shared00.fact766) (dec_false Shared00.fact771) (dec_false Shared00.fact759) (dec_false Shared00.fact776) (dec_true Shared00.fact749) (dec_true Shared00.fact777) (dec_true Shared00.fact764) (dec_true fact547) (dec_true Shared00.fact760) (dec_true fact514) (dec_true Shared00.fact745) (dec_true Shared01.fact846) (dec_false Shared01.fact843) (dec_true Shared01.fact862) (dec_true Shared00.fact747) (dec_false Shared01.fact840) (dec_false Shared01.fact866) (dec_false Shared00.fact778) (dec_false Shared00.fact751) (dec_true Shared01.fact850) (dec_true Shared00.fact753) (dec_true Shared00.fact762) (dec_true Shared00.fact742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1042 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact879, realises1042⟩
-- 00001000000111100001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1045 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1374, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1045 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  Core.mk_realises 7895056 (dec_false fact1374) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1045 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1398, realises1045⟩
-- 00000000111111100001111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1054 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared02.fact921, Shared02.fact923, Shared02.fact918, Shared02.fact924, Shared02.fact916, Shared02.fact925, Shared02.fact920, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, Shared02.fact914, fact1407, Shared02.fact926, fact1408, Shared02.fact915, Shared02.fact917, Shared02.fact919, Shared02.fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1054 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  Core.mk_realises 7896832 (dec_false Shared02.fact921) (dec_false Shared02.fact923) (dec_false Shared02.fact918) (dec_false Shared02.fact924) (dec_false Shared02.fact916) (dec_false Shared02.fact925) (dec_false Shared02.fact920) (dec_false fact1399) (dec_true fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403) (dec_true fact1404) (dec_true fact1405) (dec_true fact1406) (dec_false Shared02.fact914) (dec_false fact1407) (dec_false Shared02.fact926) (dec_false fact1408) (dec_true Shared02.fact915) (dec_true Shared02.fact917) (dec_true Shared02.fact919) (dec_true Shared02.fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1054 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact922, realises1054⟩
-- 10000001111111100001111: sum(poset-two-zeros, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1056 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1056 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  Core.mk_realises 7896961 (dec_true fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1056 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1432, realises1056⟩
-- 00000000011101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1079 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1433, fact1434, fact1435, fact1436, fact1438, fact1440, fact1442, fact1443, fact1445, fact1447, fact1449, fact1451, fact1453, fact1455, fact1457, fact1459, fact1461, fact1462, fact1463, fact1465, fact1467, fact1469, fact1471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1079 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  Core.mk_realises 7925248 (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1438) (dec_false fact1440) (dec_false fact1442) (dec_false fact1443) (dec_false fact1445) (dec_true fact1447) (dec_true fact1449) (dec_true fact1451) (dec_false fact1453) (dec_true fact1455) (dec_true fact1457) (dec_true fact1459) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1465) (dec_true fact1467) (dec_true fact1469) (dec_true fact1471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1079 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1473, realises1079⟩
-- 10000001011101110001111: sum(khalimsky-line, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1080 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1474, fact1475, fact1476, fact1477, fact1437, fact1439, fact1441, fact1478, fact1444, fact1446, fact1448, fact1450, fact1452, fact1454, fact1456, fact1458, fact1460, fact1479, fact1480, fact1464, fact1466, fact1468, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1080 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  Core.mk_realises 7925377 (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1437) (dec_false fact1439) (dec_false fact1441) (dec_true fact1478) (dec_false fact1444) (dec_true fact1446) (dec_true fact1448) (dec_true fact1450) (dec_false fact1452) (dec_true fact1454) (dec_true fact1456) (dec_true fact1458) (dec_false fact1460) (dec_false fact1479) (dec_false fact1480) (dec_true fact1464) (dec_true fact1466) (dec_true fact1468) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1080 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1472, realises1080⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1481, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact1481) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1505, realises1099⟩
-- 10000000000111111001111: closed-extension(product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1100 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1506, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1100 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  Core.mk_realises 7993345 (dec_true fact1506) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_true fact1527) (dec_true fact1528) (dec_true fact1529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1530, realises1100⟩
-- 00000000011111111001111: sum(nat-top-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1106 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  Core.mk_realises 7994880 (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1554, realises1106⟩
-- 10000001011111111001111: nat-upper-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1107 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (Countable (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) := ⟨fact600, fact326, fact328, fact330, fact124, fact333, fact335, fact609, fact129, fact400, fact340, fact342, fact439, fact345, fact410, fact137, fact674, fact350, fact352, fact142, fact355, fact357, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1107 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  Core.mk_realises 7995009 (dec_true fact600) (dec_false fact326) (dec_false fact328) (dec_false fact330) (dec_false fact124) (dec_false fact333) (dec_false fact335) (dec_true fact609) (dec_false fact129) (dec_true fact400) (dec_true fact340) (dec_true fact342) (dec_true fact439) (dec_true fact345) (dec_true fact410) (dec_true fact137) (dec_true fact674) (dec_false fact350) (dec_false fact352) (dec_true fact142) (dec_true fact355) (dec_true fact357) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace), inferInstance, fact147, realises1107⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
