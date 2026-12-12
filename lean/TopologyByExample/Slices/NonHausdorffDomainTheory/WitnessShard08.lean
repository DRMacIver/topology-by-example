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
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp19 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp21 := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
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
private noncomputable abbrev sp42 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp45 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp46 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp47 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp48 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp50 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp51 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp52 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp53 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp54 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp58 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp59 := (TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp60 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp61 := (TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp62 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp63 := (TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := (CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp65 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace
private noncomputable abbrev sp67 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)
private noncomputable abbrev sp69 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp32) :=
  propLogic22 _ _ _ Shared00.fact318 Shared01.fact897 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp32)) :=
  propLogic16 _ _ _ Shared01.fact903 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic16 _ _ _ Shared01.fact887 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp32)) :=
  propLogic16 _ _ _ Shared01.fact904 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp32) :=
  propLogic22 _ _ _ Shared02.fact682 Shared01.fact884 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic16 _ _ _ Shared01.fact905 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic16 _ _ _ Shared01.fact893 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic20 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic20 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic20 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic20 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic22 _ _ _ Shared02.fact680 Shared01.fact880 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp32)) :=
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : LocallyCompactSpace (sp32) :=
  propLogic22 _ _ _ Shared02.fact677 Shared01.fact888 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : PrespectralSpace (sp32) :=
  propLogic22 _ _ _ Shared02.fact678 Shared01.fact877 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic16 _ _ _ Shared01.fact873 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic16 _ _ _ Shared01.fact906 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp32)) :=
  propLogic20 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : ¬(Countable (sp32)) :=
  propLogic20 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp32)) :=
  propLogic16 _ _ _ Shared01.fact886 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp32)) :=
  propLogic20 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp32)) :=
  propLogic16 _ _ _ Shared01.fact870 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp32) :=
  propLogic22 _ _ _ Shared02.fact686 Shared01.fact898 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp27) :=
  propLogic23 _ _ _ Shared00.fact318 Shared02.fact476 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp27) :=
  propLogic23 _ _ _ Shared02.fact672 Shared02.fact478 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic17 _ _ _ Shared02.fact472 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp27)) :=
  propLogic17 _ _ _ Shared02.fact482 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact682 Shared02.fact469 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic17 _ _ _ Shared02.fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic17 _ _ _ Shared02.fact474 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact680 Shared02.fact467 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : ¬(CompactSpace (sp27)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : LocallyCompactSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact677 Shared02.fact473 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : PrespectralSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact678 Shared02.fact466 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic17 _ _ _ Shared02.fact465 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic17 _ _ _ Shared02.fact486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp27)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp27)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp27)) :=
  propLogic17 _ _ _ Shared02.fact470 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp27)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp27)) :=
  propLogic17 _ _ _ Shared02.fact464 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp27) :=
  propLogic23 _ _ _ Shared02.fact686 Shared02.fact477 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp53) :=
  propLogic23 _ _ _ Shared00.fact318 Shared01.fact755 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact49 : ¬(T1Space (sp53)) :=
  propLogic17 _ _ _ Shared01.fact759 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic17 _ _ _ Shared01.fact746 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact51 : ¬(T2Space (sp53)) :=
  propLogic17 _ _ _ Shared01.fact761 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic17 _ _ _ Shared01.fact740 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic17 _ _ _ Shared01.fact762 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic17 _ _ _ Shared01.fact752 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact680 Shared01.fact734 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(CompactSpace (sp53)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : LocallyCompactSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact677 Shared01.fact747 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : PrespectralSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact678 Shared01.fact728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic23 _ _ _ Shared00.fact324 Shared01.fact722 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic17 _ _ _ Shared01.fact765 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(Finite (sp53)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(Countable (sp53)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(FirstCountableTopology (sp53)) :=
  propLogic17 _ _ _ Shared01.fact744 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(SecondCountableTopology (sp53)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(BaireSpace (sp53)) :=
  propLogic17 _ _ _ Shared01.fact717 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : T0Space (sp53) :=
  propLogic23 _ _ _ Shared02.fact686 Shared01.fact757 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : TopologyByExample.TDSpace (sp34) :=
  propLogic62 _ _ _ Shared00.fact318 Shared03.fact463 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact73 : ¬(T1Space (sp34)) :=
  propLogic25 _ _ _ Shared03.fact465 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic25 _ _ _ Shared03.fact457 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact75 : ¬(T2Space (sp34)) :=
  propLogic25 _ _ _ Shared03.fact466 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact76 : TopologyByExample.DSpace (sp34) :=
  propLogic62 _ _ _ Shared02.fact682 Shared03.fact454 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact77 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic25 _ _ _ Shared03.fact467 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic25 _ _ _ Shared03.fact461 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact79 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic15 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic15 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic15 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic15 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact83 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic62 _ _ _ Shared02.fact680 Shared03.fact451 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact84 : ¬(CompactSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact85 : LocallyCompactSpace (sp34) :=
  propLogic62 _ _ _ Shared02.fact677 Shared03.fact458 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact86 : PrespectralSpace (sp34) :=
  propLogic62 _ _ _ Shared02.fact678 Shared03.fact450 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact87 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic62 _ _ _ Shared00.fact324 Shared03.fact449 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic15 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic25 _ _ _ Shared03.fact468 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact90 : ¬(Finite (sp34)) :=
  propLogic15 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact91 : ¬(Countable (sp34)) :=
  propLogic15 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact92 : ¬(FirstCountableTopology (sp34)) :=
  propLogic25 _ _ _ Shared03.fact456 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact93 : ¬(SecondCountableTopology (sp34)) :=
  propLogic15 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact94 : ¬(BaireSpace (sp34)) :=
  propLogic25 _ _ _ Shared03.fact446 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact95 : T0Space (sp34) :=
  propLogic62 _ _ _ Shared02.fact686 Shared03.fact464 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact96 : TopologyByExample.TDSpace (sp60) :=
  propLogic22 _ _ _ Shared00.fact318 Shared03.fact462 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : T1Space (sp60) :=
  propLogic22 _ _ _ Shared02.fact672 Shared03.fact242 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic16 _ _ _ Shared02.fact471 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact99 : ¬(T2Space (sp60)) :=
  propLogic16 _ _ _ Shared02.fact481 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : TopologyByExample.DSpace (sp60) :=
  propLogic22 _ _ _ Shared02.fact682 Shared03.fact453 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact229 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact230 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic16 _ _ _ Shared03.fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact149 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact148 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact107 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic22 _ _ _ Shared02.fact680 Shared03.fact184 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(CompactSpace (sp60)) :=
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact109 : LocallyCompactSpace (sp60) :=
  propLogic22 _ _ _ Shared02.fact677 Shared03.fact183 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : PrespectralSpace (sp60) :=
  propLogic22 _ _ _ Shared02.fact678 Shared03.fact182 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic22 _ _ _ Shared00.fact324 Shared03.fact448 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic16 _ _ _ Shared02.fact485 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : ¬(Finite (sp60)) :=
  propLogic16 _ _ _ Shared03.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : ¬(Countable (sp60)) :=
  propLogic20 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : ¬(FirstCountableTopology (sp60)) :=
  propLogic16 _ _ _ Shared03.fact141 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(SecondCountableTopology (sp60)) :=
  propLogic16 _ _ _ Shared03.fact225 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : ¬(BaireSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact445 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : T0Space (sp60) :=
  propLogic22 _ _ _ Shared02.fact686 Shared03.fact243 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1076 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact121 : ¬(T1Space (sp38)) :=
  propLogic20 _ _ _ Shared00.fact261 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact122 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic20 _ _ _ Shared00.fact260 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact123 : ¬(T2Space (sp38)) :=
  propLogic20 _ _ _ Shared00.fact262 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact124 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic7 _ _ Shared03.fact199 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact125 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic16 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact126 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1073 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact127 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1074 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact128 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1045 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact129 : ¬(TopologyByExample.ScottTopologySpace (sp66)) := TopologyByExample.natUpperClosedExt_not_scottTopologySpace
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic16 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1050 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1049 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1058 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact134 : ¬(CompactSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1056 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact135 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1059 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact136 : ¬(PrespectralSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1060 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact137 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic9 _ _ Shared01.fact1129 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact138 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic22 _ _ _ Shared00.fact24 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1069 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic20 _ _ _ Shared00.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact141 : ¬(Finite (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1065 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact142 : Countable (sp66) :=
  propLogic9 _ _ Shared03.fact195 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact143 : Countable (sp38) :=
  propLogic22 _ _ _ Shared02.fact1047 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact144 : ¬(FirstCountableTopology (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1044 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact145 : ¬(SecondCountableTopology (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1048 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact146 : ¬(BaireSpace (sp38)) :=
  propLogic20 _ _ _ Shared02.fact1052 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact147 : T0Space (sp66) :=
  propLogic9 _ _ Shared03.fact244 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact148 : T0Space (sp38) :=
  propLogic22 _ _ _ Shared02.fact1078 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact149 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic18 _ _ fact120 («conditional_rule.open-extension-t-d» (X := (sp38)))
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
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact153 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h306 : Nonempty (sp38) := condition151
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact154 : ¬(T2Space (sp15)) :=
  have _h309 : Nonempty (sp38) := condition151
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact155 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic18 _ _ fact125 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact156 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic18 _ _ fact126 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact157 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic18 _ _ fact127 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact158 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic18 _ _ fact128 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact159 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic18 _ _ fact130 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact160 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic18 _ _ fact131 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact161 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic18 _ _ fact132 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact162 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic18 _ _ fact133 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact163 : CompactSpace (sp15) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact164 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic18 _ _ fact135 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact165 : ¬(PrespectralSpace (sp15)) :=
  propLogic18 _ _ fact136 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact166 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic24 _ _ fact138 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic18 _ _ fact139 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact168 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h338 : Nonempty (sp38) := condition151
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact169 : ¬(Finite (sp15)) :=
  propLogic18 _ _ fact141 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact170 : Countable (sp15) :=
  propLogic24 _ _ fact143 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact171 : ¬(FirstCountableTopology (sp15)) :=
  propLogic18 _ _ fact144 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact172 : ¬(SecondCountableTopology (sp15)) :=
  propLogic18 _ _ fact145 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact173 : ¬(BaireSpace (sp15)) :=
  propLogic18 _ _ fact146 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact174 : T0Space (sp15) :=
  propLogic24 _ _ fact148 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact175 : TopologyByExample.TDSpace (sp37) :=
  propLogic23 _ _ _ Shared00.fact318 Shared00.fact549 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(T1Space (sp37)) :=
  propLogic17 _ _ _ Shared00.fact552 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic17 _ _ _ Shared00.fact540 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(T2Space (sp37)) :=
  propLogic17 _ _ _ Shared00.fact554 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic17 _ _ _ Shared00.fact533 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic17 _ _ _ Shared00.fact555 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic17 _ _ _ Shared00.fact547 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact185 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact186 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic23 _ _ _ Shared02.fact680 Shared00.fact530 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact187 : ¬(CompactSpace (sp37)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact188 : LocallyCompactSpace (sp37) :=
  propLogic23 _ _ _ Shared02.fact677 Shared00.fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact189 : PrespectralSpace (sp37) :=
  propLogic23 _ _ _ Shared02.fact678 Shared00.fact527 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact190 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic17 _ _ _ Shared00.fact523 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic17 _ _ _ Shared00.fact556 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(Finite (sp37)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(Countable (sp37)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : FirstCountableTopology (sp37) :=
  propLogic23 _ _ _ Shared00.fact338 Shared00.fact538 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(SecondCountableTopology (sp37)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : ¬(BaireSpace (sp37)) :=
  propLogic17 _ _ _ Shared00.fact520 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : T0Space (sp37) :=
  propLogic23 _ _ _ Shared02.fact686 Shared00.fact551 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact616 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(T1Space (sp19)) :=
  propLogic16 _ _ _ Shared02.fact620 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact609 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : ¬(T2Space (sp19)) :=
  propLogic16 _ _ _ Shared02.fact622 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : TopologyByExample.DSpace (sp19) :=
  propLogic22 _ _ _ Shared02.fact683 Shared02.fact600 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact623 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact615 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic16 _ _ _ Shared02.fact575 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact613 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact582 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact588 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic22 _ _ _ Shared02.fact681 Shared02.fact598 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(CompactSpace (sp19)) :=
  propLogic20 _ _ _ Shared02.fact669 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : LocallyCompactSpace (sp19) :=
  propLogic22 _ _ _ Shared02.fact684 Shared02.fact610 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : PrespectralSpace (sp19) :=
  propLogic22 _ _ _ Shared02.fact679 Shared02.fact595 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact214 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic20 _ _ _ Shared02.fact667 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic20 _ _ _ Shared02.fact685 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact626 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(Finite (sp19)) :=
  propLogic16 _ _ _ Shared02.fact604 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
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
private theorem fact220 : ¬(Countable (sp63)) :=
  have _h441 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h443 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic16 _ _ _ Shared03.fact619 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact221 : ¬(Countable (sp19)) :=
  propLogic20 _ _ _ fact220 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : FirstCountableTopology (sp63) :=
  propLogic42 _ _ _ Shared00.fact338 Shared03.fact627 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact223 : FirstCountableTopology (sp19) :=
  propLogic22 _ _ _ fact222 Shared02.fact607 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(SecondCountableTopology (sp63)) :=
  have _h452 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic5 _ _ Shared00.fact341 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact225 : ¬(SecondCountableTopology (sp19)) :=
  propLogic20 _ _ _ fact224 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(BaireSpace (sp19)) :=
  propLogic16 _ _ _ Shared02.fact587 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : T0Space (sp19) :=
  propLogic22 _ _ _ Shared02.fact687 Shared02.fact618 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : TopologyByExample.TDSpace (sp47) :=
  propLogic23 _ _ _ Shared00.fact318 Shared03.fact778 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact229 : ¬(T1Space (sp47)) :=
  propLogic17 _ _ _ Shared03.fact782 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact230 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact769 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact231 : ¬(T2Space (sp47)) :=
  propLogic17 _ _ _ Shared03.fact784 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact232 : TopologyByExample.DSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact682 Shared03.fact760 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact233 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact234 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact777 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact235 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact236 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact237 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact238 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact239 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact680 Shared03.fact758 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact240 : ¬(CompactSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact241 : LocallyCompactSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact677 Shared03.fact770 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact242 : PrespectralSpace (sp64) :=
  propLogic21 _ _ _ Shared03.fact755 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact243 : PrespectralSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact678 fact242 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact244 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact245 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact246 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact788 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact247 : ¬(Finite (sp47)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact248 : ¬(Countable (sp47)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact249 : FirstCountableTopology (sp47) :=
  propLogic23 _ _ _ Shared00.fact338 Shared03.fact767 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact250 : ¬(SecondCountableTopology (sp47)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact251 : ¬(BaireSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact749 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact252 : T0Space (sp47) :=
  propLogic23 _ _ _ Shared02.fact686 Shared03.fact780 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact253 : TopologyByExample.TDSpace (sp50) :=
  propLogic23 _ _ _ Shared00.fact318 Shared01.fact477 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact254 : T1Space (sp50) :=
  propLogic23 _ _ _ Shared02.fact672 Shared01.fact700 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact255 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact698 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : ¬(T2Space (sp50)) :=
  propLogic17 _ _ _ Shared01.fact702 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact257 : TopologyByExample.DSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact682 Shared01.fact455 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact484 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact259 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact474 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact262 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact263 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact680 Shared01.fact696 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact265 : ¬(CompactSpace (sp50)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : LocallyCompactSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact677 Shared01.fact699 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact267 : PrespectralSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact678 Shared01.fact693 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact268 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact449 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact269 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact270 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact703 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact271 : ¬(Finite (sp50)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact272 : ¬(Countable (sp50)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact273 : FirstCountableTopology (sp50) :=
  propLogic23 _ _ _ Shared00.fact338 Shared01.fact462 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact274 : ¬(SecondCountableTopology (sp50)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact275 : ¬(BaireSpace (sp50)) :=
  propLogic17 _ _ _ Shared01.fact444 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact276 : T0Space (sp50) :=
  propLogic23 _ _ _ Shared02.fact686 Shared01.fact480 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact277 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1149 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact278 : ¬(T1Space (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1151 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact279 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1139 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact280 : ¬(T2Space (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1152 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact281 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1136 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact282 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1153 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact283 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1148 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact284 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact285 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact286 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact287 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact288 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact680 Shared01.fact1133 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact289 : ¬(CompactSpace (sp42)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact290 : LocallyCompactSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact677 Shared01.fact1140 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact291 : PrespectralSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact678 Shared01.fact1132 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact292 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic23 _ _ _ Shared00.fact324 Shared01.fact1130 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1154 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact295 : ¬(Finite (sp42)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact296 : ¬(Countable (sp42)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact297 : FirstCountableTopology (sp42) :=
  propLogic23 _ _ _ Shared00.fact338 Shared01.fact1138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact298 : ¬(SecondCountableTopology (sp42)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact299 : ¬(BaireSpace (sp42)) :=
  propLogic17 _ _ _ Shared01.fact1125 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact300 : T0Space (sp42) :=
  propLogic23 _ _ _ Shared02.fact686 Shared01.fact1150 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (sp62)))
private theorem fact301 : TopologyByExample.TDSpace (sp67) :=
  propLogic22 _ _ _ Shared00.fact318 Shared02.fact555 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact302 : ¬(T1Space (sp67)) :=
  propLogic16 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic16 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact304 : ¬(T2Space (sp67)) :=
  propLogic16 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact305 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact306 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact308 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic20 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact309 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic20 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact310 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic20 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact311 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic20 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic22 _ _ _ Shared02.fact680 Shared03.fact187 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact313 : ¬(CompactSpace (sp67)) :=
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact314 : LocallyCompactSpace (sp67) :=
  propLogic22 _ _ _ Shared02.fact677 Shared03.fact186 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : PrespectralSpace (sp67) :=
  propLogic22 _ _ _ Shared02.fact678 Shared03.fact1037 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact316 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic22 _ _ _ Shared00.fact324 Shared01.fact1129 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic16 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : ¬(Finite (sp67)) :=
  propLogic16 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact320 : ¬(Countable (sp67)) :=
  propLogic20 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact321 : FirstCountableTopology (sp67) :=
  propLogic22 _ _ _ Shared00.fact338 Shared03.fact1046 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact322 : ¬(SecondCountableTopology (sp67)) :=
  propLogic20 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact323 : ¬(BaireSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : T0Space (sp67) :=
  propLogic22 _ _ _ Shared02.fact686 Shared03.fact244 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact325 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic17 _ _ _ Shared02.fact616 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact326 : ¬(T1Space (sp52)) :=
  propLogic17 _ _ _ Shared02.fact620 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact327 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic17 _ _ _ Shared02.fact609 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact328 : ¬(T2Space (sp52)) :=
  propLogic17 _ _ _ Shared02.fact622 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact329 : TopologyByExample.DSpace (sp52) :=
  propLogic23 _ _ _ Shared02.fact682 Shared02.fact600 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact330 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic17 _ _ _ Shared02.fact623 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact331 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic17 _ _ _ Shared02.fact615 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact332 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact333 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact334 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact335 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact336 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic23 _ _ _ Shared02.fact680 Shared02.fact598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact337 : ¬(CompactSpace (sp52)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact338 : LocallyCompactSpace (sp52) :=
  propLogic23 _ _ _ Shared02.fact677 Shared02.fact610 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact339 : PrespectralSpace (sp52) :=
  propLogic23 _ _ _ Shared02.fact678 Shared02.fact595 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact340 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic23 _ _ _ Shared00.fact324 Shared02.fact591 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact341 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact342 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic17 _ _ _ Shared02.fact626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact343 : ¬(Finite (sp52)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact344 : ¬(Countable (sp52)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact345 : FirstCountableTopology (sp52) :=
  propLogic23 _ _ _ Shared00.fact338 Shared02.fact607 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact346 : ¬(SecondCountableTopology (sp52)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact347 : ¬(BaireSpace (sp52)) :=
  propLogic17 _ _ _ Shared02.fact587 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact348 : T0Space (sp52) :=
  propLogic23 _ _ _ Shared02.fact686 Shared02.fact618 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact349 : TopologyByExample.TDSpace (sp56) :=
  propLogic62 _ _ _ Shared00.fact318 Shared01.fact427 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact350 : ¬(T1Space (sp56)) :=
  propLogic25 _ _ _ Shared01.fact429 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic25 _ _ _ Shared01.fact422 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact352 : ¬(T2Space (sp56)) :=
  propLogic25 _ _ _ Shared01.fact430 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact353 : TopologyByExample.DSpace (sp56) :=
  propLogic62 _ _ _ Shared02.fact682 Shared01.fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic25 _ _ _ Shared01.fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact355 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic25 _ _ _ Shared01.fact426 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact356 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic15 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact357 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic15 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact358 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic15 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact359 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic15 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact360 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic62 _ _ _ Shared02.fact680 Shared01.fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact361 : ¬(CompactSpace (sp56)) :=
  propLogic15 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact362 : LocallyCompactSpace (sp56) :=
  propLogic62 _ _ _ Shared02.fact677 Shared01.fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact363 : PrespectralSpace (sp56) :=
  propLogic62 _ _ _ Shared02.fact678 Shared01.fact416 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact364 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic62 _ _ _ Shared00.fact324 Shared01.fact415 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact365 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic15 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic25 _ _ _ Shared01.fact432 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact367 : ¬(Finite (sp56)) :=
  propLogic15 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact368 : ¬(Countable (sp56)) :=
  propLogic15 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact369 : FirstCountableTopology (sp56) :=
  propLogic62 _ _ _ Shared00.fact338 Shared01.fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact370 : ¬(SecondCountableTopology (sp56)) :=
  propLogic15 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact371 : ¬(BaireSpace (sp56)) :=
  propLogic25 _ _ _ Shared01.fact413 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact372 : T0Space (sp56) :=
  propLogic62 _ _ _ Shared02.fact686 Shared01.fact428 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact373 : TopologyByExample.TDSpace (sp69) :=
  propLogic22 _ _ _ Shared00.fact318 Shared03.fact773 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact374 : T1Space (sp69) :=
  propLogic22 _ _ _ Shared02.fact672 Shared03.fact738 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact375 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact768 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact376 : ¬(T2Space (sp69)) :=
  propLogic16 _ _ _ Shared03.fact783 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact377 : TopologyByExample.DSpace (sp69) :=
  propLogic22 _ _ _ Shared02.fact682 Shared03.fact739 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact378 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact740 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact379 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact741 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact380 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic16 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact381 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact774 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact382 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact743 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact383 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact742 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact384 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic22 _ _ _ Shared02.fact680 Shared03.fact757 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact385 : ¬(CompactSpace (sp69)) :=
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact386 : LocallyCompactSpace (sp69) :=
  propLogic22 _ _ _ Shared02.fact677 Shared03.fact756 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact387 : PrespectralSpace (sp69) :=
  propLogic22 _ _ _ Shared02.fact678 Shared03.fact755 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact388 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic22 _ _ _ Shared00.fact324 Shared01.fact199 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact389 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact787 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact391 : ¬(Finite (sp69)) :=
  propLogic16 _ _ _ Shared03.fact763 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact392 : ¬(Countable (sp69)) :=
  propLogic20 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact393 : FirstCountableTopology (sp69) :=
  propLogic22 _ _ _ Shared00.fact338 Shared03.fact766 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact394 : ¬(SecondCountableTopology (sp69)) :=
  propLogic20 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact395 : ¬(BaireSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact748 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact396 : T0Space (sp69) :=
  propLogic22 _ _ _ Shared02.fact686 Shared03.fact779 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact397 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic18 _ _ fact277 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition398 : Nonempty (sp42) := by
  have h801 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h801
  have h800 : Nonempty (sp42) := inferInstance
  exact h800
private theorem fact399 : ¬(T1Space (sp18)) :=
  have _h802 : Nonempty (sp42) := condition398
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact400 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h805 : Nonempty (sp42) := condition398
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact401 : ¬(T2Space (sp18)) :=
  have _h808 : Nonempty (sp42) := condition398
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact402 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic18 _ _ fact281 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact403 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic18 _ _ fact282 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact404 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic18 _ _ fact283 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact405 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic18 _ _ fact284 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact406 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic18 _ _ fact285 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact407 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic18 _ _ fact286 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact408 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic18 _ _ fact287 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact409 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic24 _ _ fact288 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact410 : CompactSpace (sp18) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact411 : LocallyCompactSpace (sp18) :=
  propLogic24 _ _ fact290 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact412 : PrespectralSpace (sp18) :=
  propLogic24 _ _ fact291 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact413 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic24 _ _ fact292 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact414 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic18 _ _ fact293 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact415 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h837 : Nonempty (sp42) := condition398
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact416 : ¬(Finite (sp18)) :=
  propLogic18 _ _ fact295 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact417 : ¬(Countable (sp18)) :=
  propLogic18 _ _ fact296 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact418 : FirstCountableTopology (sp18) :=
  propLogic24 _ _ fact297 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact419 : ¬(SecondCountableTopology (sp18)) :=
  propLogic18 _ _ fact298 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact420 : ¬(BaireSpace (sp18)) :=
  propLogic18 _ _ fact299 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact421 : T0Space (sp18) :=
  propLogic24 _ _ fact300 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact422 : TopologyByExample.TDSpace (sp49) :=
  propLogic24 _ _ fact301 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition423 : Nonempty (sp67) := by
  have h855 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h855
  have h854 : Nonempty (sp67) := inferInstance
  exact h854
private theorem fact424 : ¬(T1Space (sp49)) :=
  have _h856 : Nonempty (sp67) := condition423
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact425 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h859 : Nonempty (sp67) := condition423
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact426 : ¬(T2Space (sp49)) :=
  have _h862 : Nonempty (sp67) := condition423
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact427 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic18 _ _ fact305 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact428 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic18 _ _ fact306 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact429 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic18 _ _ fact307 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact430 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic18 _ _ fact308 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact431 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic18 _ _ fact309 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact432 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic18 _ _ fact310 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact433 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic18 _ _ fact311 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact434 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic24 _ _ fact312 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact435 : CompactSpace (sp49) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact436 : LocallyCompactSpace (sp49) :=
  propLogic24 _ _ fact314 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact437 : PrespectralSpace (sp49) :=
  propLogic24 _ _ fact315 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact438 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic24 _ _ fact316 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact439 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic18 _ _ fact317 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h891 : Nonempty (sp67) := condition423
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact441 : ¬(Finite (sp49)) :=
  propLogic18 _ _ fact319 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact442 : ¬(Countable (sp49)) :=
  propLogic18 _ _ fact320 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact443 : FirstCountableTopology (sp49) :=
  propLogic24 _ _ fact321 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact444 : ¬(SecondCountableTopology (sp49)) :=
  propLogic18 _ _ fact322 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact445 : ¬(BaireSpace (sp49)) :=
  propLogic18 _ _ fact323 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact446 : T0Space (sp49) :=
  propLogic24 _ _ fact324 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact447 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact984 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition448 : Nonempty TopologyByExample.NatUpperSpace := by
  have h909 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h909
private theorem fact449 : ¬(T1Space (sp66)) :=
  have _h910 : Nonempty TopologyByExample.NatUpperSpace := condition448
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact450 : ¬(T1Space (sp44)) :=
  propLogic16 _ _ _ fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact451 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h915 : Nonempty TopologyByExample.NatUpperSpace := condition448
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact452 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic16 _ _ _ fact451 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact453 : ¬(T2Space (sp66)) :=
  have _h920 : Nonempty TopologyByExample.NatUpperSpace := condition448
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact454 : ¬(T2Space (sp44)) :=
  propLogic16 _ _ _ fact453 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact455 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic16 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact456 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic7 _ _ Shared03.fact1066 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact457 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic16 _ _ _ fact456 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact458 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic7 _ _ Shared03.fact1067 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact459 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic16 _ _ _ fact458 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact460 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic20 _ _ _ Shared03.fact972 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic16 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact462 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact974 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact463 : TopologyByExample.CSpace (sp66) :=
  propLogic9 _ _ Shared03.fact1198 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact464 : TopologyByExample.CSpace (sp44) :=
  propLogic22 _ _ _ Shared03.fact976 fact463 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact465 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic9 _ _ Shared03.fact187 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact466 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic22 _ _ _ Shared03.fact980 fact465 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact467 : ¬(CompactSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact978 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact468 : LocallyCompactSpace (sp66) :=
  propLogic9 _ _ Shared03.fact186 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact469 : LocallyCompactSpace (sp44) :=
  propLogic22 _ _ _ Shared03.fact979 fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact470 : ¬(PrespectralSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact973 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact471 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic22 _ _ _ Shared03.fact977 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact472 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact983 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h961 : Nonempty TopologyByExample.NatUpperSpace := condition448
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact474 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic16 _ _ _ fact473 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact475 : ¬(Finite (sp66)) :=
  propLogic7 _ _ Shared02.fact780 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact476 : ¬(Finite (sp44)) :=
  propLogic16 _ _ _ fact475 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact477 : ¬(Countable (sp44)) :=
  propLogic20 _ _ _ Shared03.fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact478 : FirstCountableTopology (sp66) :=
  propLogic9 _ _ Shared03.fact1046 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact479 : FirstCountableTopology (sp44) :=
  propLogic22 _ _ _ Shared03.fact477 fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact480 : SecondCountableTopology (sp66) :=
  propLogic9 _ _ Shared03.fact1064 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact481 : SecondCountableTopology (sp44) :=
  propLogic22 _ _ _ Shared03.fact476 fact480 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact482 : ¬(BaireSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact975 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact483 : T0Space (sp44) :=
  propLogic22 _ _ _ Shared03.fact497 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact484 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic18 _ _ fact447 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition485 : Nonempty TopologyByExample.RealScottSpace := by
  have h986 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h986
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition486 : Nonempty (sp44) := by
  have h987 : Nonempty TopologyByExample.RealScottSpace := condition485
  let : Nonempty TopologyByExample.RealScottSpace := h987
  have h985 : Nonempty (sp44) := inferInstance
  exact h985
private theorem fact487 : ¬(T1Space (sp20)) :=
  have _h988 : Nonempty (sp44) := condition486
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h991 : Nonempty (sp44) := condition486
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact489 : ¬(T2Space (sp20)) :=
  have _h994 : Nonempty (sp44) := condition486
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact490 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic18 _ _ fact455 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic18 _ _ fact457 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic18 _ _ fact459 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic18 _ _ fact460 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact494 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic18 _ _ fact461 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact462 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact496 : TopologyByExample.CSpace (sp20) :=
  propLogic24 _ _ fact464 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact497 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic24 _ _ fact466 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact498 : CompactSpace (sp20) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact499 : LocallyCompactSpace (sp20) :=
  propLogic24 _ _ fact469 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact500 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ fact470 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic24 _ _ fact471 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact472 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1023 : Nonempty (sp44) := condition486
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact504 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact476 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact505 : ¬(Countable (sp20)) :=
  propLogic18 _ _ fact477 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact506 : FirstCountableTopology (sp20) :=
  propLogic24 _ _ fact479 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact507 : SecondCountableTopology (sp20) :=
  propLogic24 _ _ fact481 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact508 : ¬(BaireSpace (sp20)) :=
  propLogic18 _ _ fact482 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact509 : T0Space (sp20) :=
  propLogic24 _ _ fact483 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact510 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1111 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact511 : ¬(T1Space (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1113 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact512 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1106 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact513 : ¬(T2Space (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1114 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact514 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact515 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic25 _ _ _ fact514 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact516 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact517 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic25 _ _ _ fact516 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact518 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact519 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic25 _ _ _ fact518 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact520 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact521 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic16 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic25 _ _ _ fact521 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact523 : TopologyByExample.BSpace (sp66) :=
  propLogic9 _ _ Shared03.fact1195 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : TopologyByExample.BSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact1195 fact523 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact525 : TopologyByExample.BSpace (sp0) :=
  propLogic62 _ _ _ Shared03.fact1090 fact524 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact526 : TopologyByExample.CSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact1198 fact463 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact527 : TopologyByExample.CSpace (sp0) :=
  propLogic62 _ _ _ Shared03.fact1092 fact526 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact528 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact187 fact465 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact529 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic62 _ _ _ Shared03.fact1101 fact528 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact530 : ¬(CompactSpace (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1096 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact531 : LocallyCompactSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact186 fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact532 : LocallyCompactSpace (sp0) :=
  propLogic62 _ _ _ Shared03.fact1107 fact531 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact533 : PrespectralSpace (sp66) :=
  propLogic9 _ _ Shared03.fact1037 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : PrespectralSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact1037 fact533 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact535 : PrespectralSpace (sp0) :=
  propLogic62 _ _ _ Shared03.fact1098 fact534 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact536 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic22 _ _ _ Shared01.fact1129 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact537 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic62 _ _ _ Shared03.fact1095 fact536 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact538 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1108 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact539 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1115 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact540 : ¬(Finite (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1103 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact541 : ¬(Countable (sp0)) :=
  propLogic15 _ _ _ Shared03.fact1102 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact542 : FirstCountableTopology (sp46) :=
  propLogic22 _ _ _ Shared03.fact1046 fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact543 : FirstCountableTopology (sp0) :=
  propLogic62 _ _ _ Shared03.fact1105 fact542 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact544 : SecondCountableTopology (sp46) :=
  propLogic22 _ _ _ Shared03.fact1064 fact480 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact545 : SecondCountableTopology (sp0) :=
  propLogic62 _ _ _ Shared03.fact1109 fact544 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact546 : ¬(BaireSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact547 : ¬(BaireSpace (sp0)) :=
  propLogic25 _ _ _ fact546 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact548 : T0Space (sp46) :=
  propLogic22 _ _ _ Shared03.fact244 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact549 : T0Space (sp0) :=
  propLogic62 _ _ _ Shared03.fact1112 fact548 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp46)))
private theorem fact550 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact1110 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact551 : ¬(T1Space (sp10)) :=
  propLogic13 _ _ _ Shared00.fact481 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact552 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact483 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact553 : ¬(T2Space (sp10)) :=
  propLogic13 _ _ _ Shared00.fact486 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact554 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic17 _ _ _ fact514 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact555 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic17 _ _ _ fact516 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact556 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic17 _ _ _ fact518 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact557 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic13 _ _ _ Shared03.fact1087 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact558 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic17 _ _ _ fact521 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact559 : TopologyByExample.BSpace (sp10) :=
  propLogic23 _ _ _ Shared03.fact1089 fact524 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact560 : TopologyByExample.CSpace (sp10) :=
  propLogic23 _ _ _ Shared03.fact1091 fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact561 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic23 _ _ _ Shared03.fact1100 fact528 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact562 : CompactSpace (sp66) :=
  propLogic9 _ _ Shared03.fact170 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact563 : CompactSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact170 fact562 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact564 : CompactSpace (sp10) :=
  propLogic23 _ _ _ Shared02.fact711 fact563 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact565 : LocallyCompactSpace (sp10) :=
  propLogic23 _ _ _ Shared03.fact1099 fact531 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact566 : PrespectralSpace (sp10) :=
  propLogic23 _ _ _ Shared03.fact1097 fact534 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact567 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic23 _ _ _ Shared03.fact1094 fact536 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact568 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact484 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact569 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact488 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact570 : ¬(Finite (sp10)) :=
  propLogic13 _ _ _ Shared00.fact478 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact571 : ¬(Countable (sp10)) :=
  propLogic13 _ _ _ Shared03.fact1086 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact572 : FirstCountableTopology (sp10) :=
  propLogic23 _ _ _ Shared03.fact1104 fact542 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact573 : SecondCountableTopology (sp10) :=
  propLogic23 _ _ _ Shared03.fact1085 fact544 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact574 : ¬(BaireSpace (sp10)) :=
  propLogic17 _ _ _ fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact575 : T0Space (sp10) :=
  propLogic23 _ _ _ Shared03.fact1084 fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp46)))
private theorem fact576 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact616 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact577 : ¬(T1Space (sp8)) :=
  propLogic15 _ _ _ Shared02.fact620 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact578 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact609 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact579 : ¬(T2Space (sp8)) :=
  propLogic15 _ _ _ Shared02.fact622 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact580 : TopologyByExample.DSpace (sp8) :=
  propLogic62 _ _ _ Shared02.fact600 Shared03.fact1161 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact581 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact623 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact582 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact615 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic15 _ _ _ Shared02.fact575 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact613 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact582 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact588 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact587 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic62 _ _ _ Shared02.fact598 Shared03.fact1141 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact588 : ¬(CompactSpace (sp8)) :=
  propLogic25 _ _ _ Shared03.fact1132 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact589 : LocallyCompactSpace (sp8) :=
  propLogic62 _ _ _ Shared02.fact610 Shared03.fact1155 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact590 : PrespectralSpace (sp8) :=
  propLogic62 _ _ _ Shared02.fact595 Shared03.fact1136 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact591 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic25 _ _ _ Shared03.fact1130 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic25 _ _ _ Shared03.fact1157 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact626 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact594 : ¬(Finite (sp8)) :=
  propLogic15 _ _ _ Shared02.fact604 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact595 : Countable (sp8) :=
  propLogic62 _ _ _ Shared02.fact599 Shared03.fact1144 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact596 : FirstCountableTopology (sp8) :=
  propLogic62 _ _ _ Shared02.fact607 Shared03.fact1151 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact597 : SecondCountableTopology (sp8) :=
  propLogic62 _ _ _ Shared02.fact614 Shared03.fact1165 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact598 : ¬(BaireSpace (sp8)) :=
  propLogic15 _ _ _ Shared02.fact587 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact599 : T0Space (sp8) :=
  propLogic62 _ _ _ Shared02.fact618 Shared03.fact1171 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp58)))
private theorem fact600 : TopologyByExample.TDSpace (sp40) :=
  propLogic23 _ _ _ Shared02.fact249 Shared03.fact778 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact601 : ¬(T1Space (sp40)) :=
  propLogic13 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact603 : ¬(T2Space (sp40)) :=
  propLogic13 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact604 : TopologyByExample.DSpace (sp40) :=
  propLogic23 _ _ _ Shared03.fact1058 Shared03.fact760 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact777 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact607 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic17 _ _ _ Shared03.fact737 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact608 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact775 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact609 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact744 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact610 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact750 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact611 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic23 _ _ _ Shared03.fact1040 Shared03.fact758 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact612 : ¬(CompactSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact613 : LocallyCompactSpace (sp40) :=
  propLogic23 _ _ _ Shared03.fact1039 Shared03.fact770 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact614 : PrespectralSpace (sp40) :=
  propLogic23 _ _ _ Shared03.fact1036 fact242 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact618 : ¬(Finite (sp40)) :=
  propLogic13 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact619 : Countable (sp40) :=
  propLogic23 _ _ _ Shared03.fact1062 Shared03.fact759 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact620 : FirstCountableTopology (sp40) :=
  propLogic23 _ _ _ Shared03.fact1045 Shared03.fact767 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact621 : SecondCountableTopology (sp40) :=
  propLogic23 _ _ _ Shared03.fact1063 Shared03.fact776 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact622 : ¬(BaireSpace (sp40)) :=
  propLogic17 _ _ _ Shared03.fact749 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact623 : T0Space (sp40) :=
  propLogic23 _ _ _ Shared03.fact1070 Shared03.fact780 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact624 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact625 : ¬(T1Space (sp7)) :=
  propLogic20 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact627 : ¬(T2Space (sp7)) :=
  propLogic20 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact628 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic13 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact629 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic16 _ _ _ fact628 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact630 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic13 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic16 _ _ _ fact630 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic13 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact633 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic16 _ _ _ fact632 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact634 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic20 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact635 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact1060 Shared03.fact1162 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact636 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic22 _ _ _ Shared03.fact394 fact635 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact637 : TopologyByExample.BSpace (sp58) :=
  propLogic21 _ _ _ Shared03.fact1035 Shared03.fact526 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact638 : TopologyByExample.BSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact1195 fact637 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact639 : TopologyByExample.BSpace (sp7) :=
  propLogic22 _ _ _ Shared03.fact177 fact638 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact640 : TopologyByExample.CSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact1198 Shared03.fact1160 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact641 : TopologyByExample.CSpace (sp7) :=
  propLogic22 _ _ _ Shared03.fact178 fact640 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact642 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact187 Shared03.fact1141 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact643 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic22 _ _ _ Shared03.fact180 fact642 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact644 : ¬(CompactSpace (sp30)) :=
  propLogic17 _ _ _ Shared03.fact1132 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact645 : ¬(CompactSpace (sp7)) :=
  propLogic16 _ _ _ fact644 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact646 : LocallyCompactSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact186 Shared03.fact1155 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact647 : LocallyCompactSpace (sp7) :=
  propLogic22 _ _ _ Shared03.fact179 fact646 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact648 : PrespectralSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact1037 Shared03.fact1136 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact649 : PrespectralSpace (sp7) :=
  propLogic22 _ _ _ Shared03.fact389 fact648 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact650 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic17 _ _ _ Shared03.fact1130 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact651 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic16 _ _ _ fact650 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact652 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic17 _ _ _ Shared03.fact1157 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact653 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ _ fact652 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact654 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact655 : ¬(Finite (sp7)) :=
  propLogic20 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact656 : Countable (sp30) :=
  propLogic23 _ _ _ Shared03.fact195 Shared03.fact1144 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact657 : Countable (sp7) :=
  propLogic22 _ _ _ Shared03.fact192 fact656 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact658 : FirstCountableTopology (sp30) :=
  propLogic23 _ _ _ Shared03.fact1046 Shared03.fact1151 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact659 : FirstCountableTopology (sp7) :=
  propLogic22 _ _ _ Shared03.fact392 fact658 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact660 : SecondCountableTopology (sp30) :=
  propLogic23 _ _ _ Shared03.fact1064 Shared03.fact1165 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact661 : SecondCountableTopology (sp7) :=
  propLogic22 _ _ _ Shared03.fact391 fact660 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact662 : ¬(BaireSpace (sp30)) :=
  propLogic13 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact663 : ¬(BaireSpace (sp7)) :=
  propLogic16 _ _ _ fact662 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact664 : T0Space (sp30) :=
  propLogic23 _ _ _ Shared03.fact244 Shared03.fact1171 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact665 : T0Space (sp7) :=
  propLogic22 _ _ _ Shared03.fact240 fact664 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp30)))
private theorem fact666 : TopologyByExample.TDSpace (sp30) :=
  propLogic23 _ _ _ Shared02.fact555 Shared00.fact708 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact667 : ¬(T1Space (sp30)) :=
  propLogic13 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact668 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic13 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact669 : ¬(T2Space (sp30)) :=
  propLogic13 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact670 : AlexandrovDiscrete (sp58) :=
  propLogic21 _ _ _ Shared03.fact1034 Shared03.fact525 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact671 : AlexandrovDiscrete (sp30) :=
  propLogic23 _ _ _ Shared03.fact185 fact670 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact672 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic13 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact673 : ¬(Finite (sp30)) :=
  propLogic13 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp58)))
private theorem fact674 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic13 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact675 : ¬(T1Space (sp36)) :=
  propLogic13 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact676 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic13 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact677 : ¬(T2Space (sp36)) :=
  propLogic13 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact678 : TopologyByExample.DSpace (sp36) :=
  propLogic23 _ _ _ Shared03.fact384 Shared03.fact760 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact679 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic17 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact680 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic17 _ _ _ Shared03.fact777 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact681 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic13 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact682 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic17 _ _ _ Shared03.fact775 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic17 _ _ _ Shared03.fact744 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact684 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic17 _ _ _ Shared03.fact750 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact685 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic23 _ _ _ Shared03.fact180 Shared03.fact758 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact686 : CompactSpace (sp36) :=
  propLogic23 _ _ _ Shared03.fact165 Shared03.fact753 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact687 : LocallyCompactSpace (sp36) :=
  propLogic23 _ _ _ Shared03.fact179 Shared03.fact770 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact688 : PrespectralSpace (sp36) :=
  propLogic23 _ _ _ Shared03.fact389 fact242 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact689 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic17 _ _ _ Shared03.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact690 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic17 _ _ _ Shared03.fact772 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic13 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact692 : ¬(Finite (sp36)) :=
  propLogic13 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact693 : Countable (sp36) :=
  propLogic23 _ _ _ Shared03.fact192 Shared03.fact759 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact694 : FirstCountableTopology (sp36) :=
  propLogic23 _ _ _ Shared03.fact392 Shared03.fact767 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact695 : SecondCountableTopology (sp36) :=
  propLogic23 _ _ _ Shared03.fact391 Shared03.fact776 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact696 : ¬(BaireSpace (sp36)) :=
  propLogic17 _ _ _ Shared03.fact749 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact697 : T0Space (sp36) :=
  propLogic23 _ _ _ Shared03.fact240 Shared03.fact780 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact698 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic15 _ _ _ Shared00.fact942 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact699 : ¬(T1Space (sp2)) :=
  propLogic15 _ _ _ Shared00.fact944 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic15 _ _ _ Shared00.fact938 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact701 : ¬(T2Space (sp2)) :=
  propLogic15 _ _ _ Shared00.fact945 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact702 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic25 _ _ _ fact514 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact703 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic25 _ _ _ fact516 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact704 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic25 _ _ _ fact518 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact705 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic15 _ _ _ Shared00.fact923 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact706 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic25 _ _ _ fact521 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact707 : TopologyByExample.BSpace (sp2) :=
  propLogic62 _ _ _ Shared00.fact924 fact524 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact708 : TopologyByExample.CSpace (sp2) :=
  propLogic62 _ _ _ Shared00.fact925 fact526 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact709 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic62 _ _ _ Shared00.fact932 fact528 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact710 : ¬(CompactSpace (sp2)) :=
  propLogic15 _ _ _ Shared00.fact929 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact711 : LocallyCompactSpace (sp2) :=
  propLogic62 _ _ _ Shared00.fact939 fact531 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact712 : PrespectralSpace (sp2) :=
  propLogic62 _ _ _ Shared00.fact931 fact534 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact713 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic62 _ _ _ Shared00.fact928 fact536 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact714 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic15 _ _ _ Shared00.fact940 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact715 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic15 _ _ _ Shared00.fact946 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact716 : ¬(Finite (sp2)) :=
  propLogic15 _ _ _ Shared00.fact934 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact717 : Countable (sp46) :=
  propLogic22 _ _ _ Shared03.fact195 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact718 : Countable (sp2) :=
  propLogic62 _ _ _ Shared00.fact933 fact717 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact719 : FirstCountableTopology (sp2) :=
  propLogic62 _ _ _ Shared00.fact937 fact542 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact720 : SecondCountableTopology (sp2) :=
  propLogic62 _ _ _ Shared00.fact941 fact544 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact721 : ¬(BaireSpace (sp2)) :=
  propLogic25 _ _ _ fact546 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact722 : T0Space (sp2) :=
  propLogic62 _ _ _ Shared00.fact943 fact548 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp46)))
private theorem fact723 : TopologyByExample.TDSpace (sp66) :=
  propLogic9 _ _ Shared02.fact555 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact724 : TopologyByExample.TDSpace (sp46) :=
  propLogic22 _ _ _ Shared02.fact555 fact723 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact725 : TopologyByExample.TDSpace (sp16) :=
  propLogic22 _ _ _ Shared02.fact249 fact724 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact726 : ¬(T1Space (sp16)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact727 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact728 : ¬(T2Space (sp16)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact729 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic16 _ _ _ fact514 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact730 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic16 _ _ _ fact516 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact731 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic16 _ _ _ fact518 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact732 : AlexandrovDiscrete (sp66) :=
  propLogic0 _ _ Shared03.fact185 (fun _ ↦ «conditional_rule.closed-extension-alexandrov» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact733 : AlexandrovDiscrete (sp46) :=
  propLogic22 _ _ _ Shared03.fact185 fact732 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact734 : AlexandrovDiscrete (sp16) :=
  propLogic22 _ _ _ Shared03.fact1034 fact733 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact735 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic16 _ _ _ fact521 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact736 : TopologyByExample.BSpace (sp16) :=
  propLogic22 _ _ _ Shared03.fact1035 fact524 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact737 : TopologyByExample.CSpace (sp16) :=
  propLogic22 _ _ _ Shared03.fact1057 fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact738 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic22 _ _ _ Shared03.fact1040 fact528 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact739 : ¬(CompactSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact740 : LocallyCompactSpace (sp16) :=
  propLogic22 _ _ _ Shared03.fact1039 fact531 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact741 : PrespectralSpace (sp16) :=
  propLogic22 _ _ _ Shared03.fact1036 fact534 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact742 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic22 _ _ _ Shared03.fact1093 fact536 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact743 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact744 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact745 : ¬(Finite (sp16)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact746 : Countable (sp16) :=
  propLogic22 _ _ _ Shared03.fact1062 fact717 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact747 : FirstCountableTopology (sp16) :=
  propLogic22 _ _ _ Shared03.fact1045 fact542 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact748 : SecondCountableTopology (sp16) :=
  propLogic22 _ _ _ Shared03.fact1063 fact544 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact749 : ¬(BaireSpace (sp16)) :=
  propLogic16 _ _ _ fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact750 : T0Space (sp16) :=
  propLogic22 _ _ _ Shared03.fact1070 fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp46)))
private theorem fact751 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic20 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact752 : ¬(T1Space (sp13)) :=
  propLogic20 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact753 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic20 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact754 : ¬(T2Space (sp13)) :=
  propLogic20 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact755 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic16 _ _ _ fact514 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic16 _ _ _ fact516 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact757 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic16 _ _ _ fact518 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact758 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic20 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact759 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic16 _ _ _ fact521 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact760 : TopologyByExample.BSpace (sp13) :=
  propLogic22 _ _ _ Shared03.fact177 fact524 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact761 : TopologyByExample.CSpace (sp13) :=
  propLogic22 _ _ _ Shared03.fact178 fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact762 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic22 _ _ _ Shared03.fact180 fact528 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact763 : CompactSpace (sp13) :=
  propLogic22 _ _ _ Shared03.fact165 fact563 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact764 : LocallyCompactSpace (sp13) :=
  propLogic22 _ _ _ Shared03.fact179 fact531 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact765 : PrespectralSpace (sp13) :=
  propLogic22 _ _ _ Shared03.fact389 fact534 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact766 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic22 _ _ _ Shared03.fact388 fact536 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact767 : TopologicalSpace.NoetherianSpace (sp66) :=
  propLogic9 _ _ Shared03.fact169 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact768 : TopologicalSpace.NoetherianSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact169 fact767 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact769 : TopologicalSpace.NoetherianSpace (sp13) :=
  propLogic22 _ _ _ Shared03.fact164 fact768 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact770 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact771 : ¬(Finite (sp13)) :=
  propLogic20 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact772 : Countable (sp13) :=
  propLogic22 _ _ _ Shared03.fact192 fact717 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact773 : FirstCountableTopology (sp13) :=
  propLogic22 _ _ _ Shared03.fact392 fact542 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact774 : SecondCountableTopology (sp13) :=
  propLogic22 _ _ _ Shared03.fact391 fact544 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact775 : ¬(BaireSpace (sp13)) :=
  propLogic16 _ _ _ fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact776 : T0Space (sp13) :=
  propLogic22 _ _ _ Shared03.fact240 fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact777 : ¬(T1Space (sp46)) :=
  propLogic20 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic20 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact779 : ¬(T2Space (sp46)) :=
  propLogic20 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact780 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic20 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact781 : ¬(Finite (sp46)) :=
  propLogic20 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp66)))
private theorem fact782 : TopologicalSpace.NoetherianSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact164 Shared03.fact169 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact783 : ¬(Finite (sp62)) :=
  propLogic15 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact784 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact656 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact785 : ¬(T1Space (sp21)) :=
  propLogic15 _ _ _ Shared02.fact659 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact650 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact787 : ¬(T2Space (sp21)) :=
  propLogic15 _ _ _ Shared02.fact660 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact788 : TopologyByExample.DSpace (sp21) :=
  propLogic62 _ _ _ Shared02.fact647 Shared02.fact683 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact661 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact654 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact791 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic15 _ _ _ Shared02.fact628 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact652 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact629 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact636 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact795 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic62 _ _ _ Shared02.fact643 Shared02.fact681 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact796 : ¬(CompactSpace (sp21)) :=
  propLogic25 _ _ _ Shared02.fact669 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact797 : LocallyCompactSpace (sp21) :=
  propLogic62 _ _ _ Shared02.fact651 Shared02.fact684 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact798 : PrespectralSpace (sp21) :=
  propLogic62 _ _ _ Shared02.fact641 Shared02.fact679 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact799 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic25 _ _ _ Shared02.fact667 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic25 _ _ _ Shared02.fact685 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact662 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact802 : ¬(Finite (sp21)) :=
  propLogic15 _ _ _ Shared02.fact648 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact803 : ¬(Countable (sp21)) :=
  propLogic15 _ _ _ Shared02.fact644 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact804 : ¬(FirstCountableTopology (sp21)) :=
  propLogic15 _ _ _ Shared02.fact649 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact805 : ¬(SecondCountableTopology (sp21)) :=
  propLogic15 _ _ _ Shared02.fact653 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact806 : BaireSpace (sp21) :=
  propLogic62 _ _ _ Shared02.fact635 Shared02.fact666 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact807 : T0Space (sp21) :=
  propLogic62 _ _ _ Shared02.fact657 Shared02.fact687 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact808 : TopologyByExample.TDSpace (sp48) :=
  propLogic23 _ _ _ Shared00.fact318 Shared01.fact792 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact809 : ¬(T1Space (sp48)) :=
  propLogic17 _ _ _ Shared01.fact795 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact811 : ¬(T2Space (sp48)) :=
  propLogic17 _ _ _ Shared01.fact796 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact812 : TopologyByExample.DSpace (sp48) :=
  propLogic23 _ _ _ Shared02.fact682 Shared01.fact785 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact797 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact789 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact815 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact819 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic23 _ _ _ Shared02.fact680 Shared01.fact783 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact820 : ¬(CompactSpace (sp48)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact821 : LocallyCompactSpace (sp48) :=
  propLogic23 _ _ _ Shared02.fact677 Shared01.fact788 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact822 : PrespectralSpace (sp48) :=
  propLogic23 _ _ _ Shared02.fact678 Shared01.fact781 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact823 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact777 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact798 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact826 : ¬(Finite (sp48)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact827 : ¬(Countable (sp48)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact828 : ¬(FirstCountableTopology (sp48)) :=
  propLogic17 _ _ _ Shared01.fact786 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact829 : ¬(SecondCountableTopology (sp48)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact830 : BaireSpace (sp48) :=
  propLogic23 _ _ _ Shared02.fact664 Shared01.fact775 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact831 : T0Space (sp48) :=
  propLogic23 _ _ _ Shared02.fact686 Shared01.fact793 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact832 : TopologyByExample.TDSpace (sp51) :=
  propLogic23 _ _ _ Shared00.fact318 Shared03.fact822 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact833 : T1Space (sp51) :=
  propLogic23 _ _ _ Shared02.fact672 Shared03.fact825 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact834 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic17 _ _ _ Shared03.fact812 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact835 : ¬(T2Space (sp51)) :=
  propLogic17 _ _ _ Shared03.fact826 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact836 : TopologyByExample.DSpace (sp51) :=
  propLogic23 _ _ _ Shared02.fact682 Shared03.fact808 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact837 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic17 _ _ _ Shared03.fact827 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact838 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic17 _ _ _ Shared03.fact820 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact839 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact840 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact841 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact842 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact843 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic23 _ _ _ Shared02.fact680 Shared03.fact803 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact844 : ¬(CompactSpace (sp51)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact845 : LocallyCompactSpace (sp51) :=
  propLogic23 _ _ _ Shared02.fact677 Shared03.fact813 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact846 : PrespectralSpace (sp51) :=
  propLogic23 _ _ _ Shared02.fact678 Shared03.fact800 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact847 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic17 _ _ _ Shared03.fact795 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact848 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact849 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic17 _ _ _ Shared03.fact828 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact850 : ¬(Finite (sp51)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact851 : ¬(Countable (sp51)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact852 : ¬(FirstCountableTopology (sp51)) :=
  propLogic17 _ _ _ Shared03.fact811 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact853 : ¬(SecondCountableTopology (sp51)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact854 : BaireSpace (sp51) :=
  propLogic23 _ _ _ Shared02.fact664 Shared03.fact793 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact855 : T0Space (sp51) :=
  propLogic23 _ _ _ Shared02.fact686 Shared03.fact824 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact856 : TopologyByExample.TDSpace (sp26) :=
  propLogic24 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition857 : Nonempty (sp53) := by
  have h1733 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h1733
  have h1732 : Nonempty (sp53) := inferInstance
  exact h1732
private theorem fact858 : ¬(T1Space (sp26)) :=
  have _h1734 : Nonempty (sp53) := condition857
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact859 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1737 : Nonempty (sp53) := condition857
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact860 : ¬(T2Space (sp26)) :=
  have _h1740 : Nonempty (sp53) := condition857
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact861 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic18 _ _ fact52 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact862 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic18 _ _ fact53 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact863 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic18 _ _ fact54 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact864 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic14 _ _ fact55 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact865 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic27 _ _ _ fact56 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact866 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ fact57 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact867 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic18 _ _ fact58 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact868 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic24 _ _ fact59 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact869 : ¬(CompactSpace (sp26)) :=
  propLogic18 _ _ fact60 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact870 : LocallyCompactSpace (sp26) :=
  propLogic24 _ _ fact61 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact871 : PrespectralSpace (sp26) :=
  propLogic24 _ _ fact62 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact872 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic24 _ _ fact63 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact873 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ fact64 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact874 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1769 : Nonempty (sp53) := condition857
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact875 : ¬(Finite (sp26)) :=
  propLogic18 _ _ fact66 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact876 : ¬(Countable (sp26)) :=
  propLogic18 _ _ fact67 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact877 : ¬(FirstCountableTopology (sp26)) :=
  propLogic18 _ _ fact68 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact878 : ¬(SecondCountableTopology (sp26)) :=
  propLogic18 _ _ fact69 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact879 : BaireSpace (sp26) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact880 : T0Space (sp26) :=
  propLogic24 _ _ fact71 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact881 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic17 _ _ _ Shared02.fact656 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact882 : ¬(T1Space (sp54)) :=
  propLogic17 _ _ _ Shared02.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact883 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic17 _ _ _ Shared02.fact650 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact884 : ¬(T2Space (sp54)) :=
  propLogic17 _ _ _ Shared02.fact660 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact885 : TopologyByExample.DSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact682 Shared02.fact647 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact886 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic17 _ _ _ Shared02.fact661 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact887 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic17 _ _ _ Shared02.fact654 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact888 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact889 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact890 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact891 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact892 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact680 Shared02.fact643 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact893 : ¬(CompactSpace (sp54)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact894 : LocallyCompactSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact677 Shared02.fact651 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact895 : PrespectralSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact678 Shared02.fact641 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact896 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic23 _ _ _ Shared00.fact324 Shared02.fact638 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact897 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact898 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic17 _ _ _ Shared02.fact662 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact899 : ¬(Finite (sp54)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact900 : ¬(Countable (sp54)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact901 : ¬(FirstCountableTopology (sp54)) :=
  propLogic17 _ _ _ Shared02.fact649 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact902 : ¬(SecondCountableTopology (sp54)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact903 : BaireSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact664 Shared02.fact635 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact904 : T0Space (sp54) :=
  propLogic23 _ _ _ Shared02.fact686 Shared02.fact657 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact905 : TopologyByExample.TDSpace (sp57) :=
  propLogic62 _ _ _ Shared00.fact318 Shared02.fact356 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact906 : ¬(T1Space (sp57)) :=
  propLogic25 _ _ _ Shared02.fact358 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact907 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact351 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact908 : ¬(T2Space (sp57)) :=
  propLogic25 _ _ _ Shared02.fact359 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact909 : TopologyByExample.DSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact682 Shared02.fact347 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact910 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact911 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact355 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact912 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic15 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact913 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic15 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact914 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic15 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact915 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic15 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact916 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact680 Shared02.fact345 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact917 : ¬(CompactSpace (sp57)) :=
  propLogic15 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact918 : LocallyCompactSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact677 Shared02.fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact919 : PrespectralSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact678 Shared02.fact344 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact920 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic62 _ _ _ Shared00.fact324 Shared02.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact921 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic15 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact922 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact361 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact923 : ¬(Finite (sp57)) :=
  propLogic15 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact924 : ¬(Countable (sp57)) :=
  propLogic15 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact925 : ¬(FirstCountableTopology (sp57)) :=
  propLogic25 _ _ _ Shared02.fact349 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact926 : ¬(SecondCountableTopology (sp57)) :=
  propLogic15 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact927 : BaireSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact664 Shared02.fact341 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact928 : T0Space (sp57) :=
  propLogic62 _ _ _ Shared02.fact686 Shared02.fact357 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact929 : TopologyByExample.TDSpace (sp70) :=
  propLogic22 _ _ _ Shared00.fact318 Shared03.fact821 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact930 : T1Space (sp70) :=
  propLogic22 _ _ _ Shared02.fact672 Shared03.fact805 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact931 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic16 _ _ _ Shared02.fact192 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact932 : ¬(T2Space (sp70)) :=
  propLogic16 _ _ _ Shared02.fact196 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact933 : TopologyByExample.DSpace (sp70) :=
  propLogic22 _ _ _ Shared02.fact682 Shared03.fact806 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact934 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic16 _ _ _ Shared03.fact818 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact935 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic16 _ _ _ Shared03.fact819 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact936 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic16 _ _ _ Shared02.fact173 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact937 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic16 _ _ _ Shared02.fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact938 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic16 _ _ _ Shared02.fact179 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact939 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic16 _ _ _ Shared02.fact178 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact940 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic22 _ _ _ Shared02.fact680 Shared03.fact802 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact941 : ¬(CompactSpace (sp70)) :=
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact942 : LocallyCompactSpace (sp70) :=
  propLogic22 _ _ _ Shared02.fact677 Shared03.fact801 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact943 : PrespectralSpace (sp70) :=
  propLogic22 _ _ _ Shared02.fact678 Shared03.fact799 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact944 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic22 _ _ _ Shared00.fact324 Shared02.fact182 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact945 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact946 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic16 _ _ _ Shared02.fact198 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact947 : ¬(Finite (sp70)) :=
  propLogic16 _ _ _ Shared02.fact191 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact948 : ¬(Countable (sp70)) :=
  propLogic16 _ _ _ Shared02.fact189 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact949 : ¬(FirstCountableTopology (sp70)) :=
  propLogic16 _ _ _ Shared03.fact810 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact950 : ¬(SecondCountableTopology (sp70)) :=
  propLogic16 _ _ _ Shared03.fact816 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact951 : BaireSpace (sp70) :=
  propLogic22 _ _ _ Shared02.fact664 Shared03.fact792 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact952 : T0Space (sp70) :=
  propLogic22 _ _ _ Shared02.fact686 Shared03.fact823 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact953 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic18 _ _ fact120 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact954 : ¬(T1Space (sp14)) :=
  have _h1930 : Nonempty (sp38) := condition151
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact955 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1933 : Nonempty (sp38) := condition151
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact956 : ¬(T2Space (sp14)) :=
  have _h1936 : Nonempty (sp38) := condition151
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact957 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic18 _ _ fact125 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact958 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ fact126 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact959 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ fact127 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact960 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic14 _ _ fact128 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact961 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic27 _ _ _ fact130 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact962 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic18 _ _ fact131 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact963 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic18 _ _ fact132 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact964 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic18 _ _ fact133 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact965 : ¬(CompactSpace (sp14)) :=
  propLogic18 _ _ fact134 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact966 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic18 _ _ fact135 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact967 : ¬(PrespectralSpace (sp14)) :=
  propLogic18 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact968 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic24 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact969 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic18 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact970 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1965 : Nonempty (sp38) := condition151
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact971 : ¬(Finite (sp14)) :=
  propLogic18 _ _ fact141 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact972 : Countable (sp14) :=
  propLogic24 _ _ fact143 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact973 : ¬(FirstCountableTopology (sp14)) :=
  propLogic18 _ _ fact144 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact974 : ¬(SecondCountableTopology (sp14)) :=
  propLogic18 _ _ fact145 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact975 : BaireSpace (sp14) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact976 : T0Space (sp14) :=
  propLogic24 _ _ fact148 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact977 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic7 _ _ fact149 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact978 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic7 _ _ fact155 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact979 : ¬(T1Space (sp3)) :=
  propLogic2 _ _ fact978 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp3)))
private theorem fact980 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic7 _ _ fact156 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact981 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact982 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact983 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h1994 : Nonempty (sp38) := condition151
  propLogic10 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact984 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic5 _ _ fact983 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact985 : ¬(T2Space (sp3)) :=
  propLogic35 _ _ _ fact982 fact984 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact986 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic7 _ _ fact157 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact987 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic5 _ _ fact158 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact988 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact159 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact989 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic7 _ _ fact160 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact990 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic7 _ _ fact161 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact991 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic7 _ _ fact162 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact992 : CompactSpace (sp3) :=
  propLogic9 _ _ fact163 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact993 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic7 _ _ fact164 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact994 : ¬(PrespectralSpace (sp3)) :=
  propLogic7 _ _ fact165 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact995 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic9 _ _ fact166 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact996 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic7 _ _ fact167 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact997 : LocallyPathConnectedSpace (sp3) :=
  propLogic8 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp15)))
private theorem fact998 : LocallyConnectedSpace (sp3) :=
  propLogic0 _ _ fact997 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact999 : CountablyCompactSpace (sp15) :=
  propLogic8 _ («conditional_rule.open-extension-countably-compact» (X := (sp38)))
private theorem fact1000 : CountablyCompactSpace (sp3) :=
  propLogic9 _ _ fact999 («conditional_rule.closed-extension-countably-compact» (X := (sp15)))
private theorem fact1001 : ¬(FirstCountableTopology (sp3)) :=
  propLogic7 _ _ fact171 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1002 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic38 _ _ _ fact1000 fact1001 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1003 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic38 _ _ _ fact998 fact1002 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1004 : ¬(Finite (sp3)) :=
  propLogic7 _ _ fact169 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1005 : Countable (sp3) :=
  propLogic9 _ _ fact170 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1006 : ¬(SecondCountableTopology (sp3)) :=
  propLogic7 _ _ fact172 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1007 : BaireSpace (sp3) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1008 : T0Space (sp3) :=
  propLogic9 _ _ fact174 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1009 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic16 _ _ _ Shared01.fact676 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(T1Space (sp5)) :=
  propLogic16 _ _ _ Shared01.fact679 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic16 _ _ _ Shared01.fact669 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : ¬(T2Space (sp5)) :=
  propLogic16 _ _ _ Shared01.fact681 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic16 _ _ _ Shared01.fact658 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic16 _ _ _ Shared01.fact682 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic16 _ _ _ Shared01.fact675 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ _ Shared01.fact632 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic16 _ _ _ Shared01.fact671 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2064 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2065 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic16 _ _ _ Shared03.fact597 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1019 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic20 _ _ _ fact1018 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1020 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2070 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2071 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic16 _ _ _ Shared03.fact596 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1021 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic20 _ _ _ fact1020 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1022 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic22 _ _ _ Shared02.fact681 Shared01.fact653 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1023 : ¬(CompactSpace (sp5)) :=
  propLogic20 _ _ _ Shared02.fact669 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1024 : LocallyCompactSpace (sp5) :=
  propLogic22 _ _ _ Shared02.fact684 Shared01.fact670 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : PrespectralSpace (sp5) :=
  propLogic22 _ _ _ Shared02.fact679 Shared01.fact650 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic20 _ _ _ Shared02.fact667 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic20 _ _ _ Shared02.fact685 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic16 _ _ _ Shared01.fact689 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(Finite (sp5)) :=
  propLogic16 _ _ _ Shared01.fact661 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : ¬(Countable (sp5)) :=
  propLogic16 _ _ _ Shared01.fact656 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : FirstCountableTopology (sp5) :=
  propLogic22 _ _ _ fact222 Shared01.fact665 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : ¬(SecondCountableTopology (sp5)) :=
  propLogic16 _ _ _ Shared01.fact673 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : BaireSpace (sp5) :=
  propLogic22 _ _ _ Shared02.fact666 Shared01.fact640 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : T0Space (sp5) :=
  propLogic22 _ _ _ Shared02.fact687 Shared01.fact677 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : TopologyByExample.TDSpace (sp24) :=
  propLogic23 _ _ _ Shared00.fact318 Shared03.fact645 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1036 : ¬(T1Space (sp24)) :=
  propLogic17 _ _ _ Shared03.fact649 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1037 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact630 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1038 : ¬(T2Space (sp24)) :=
  propLogic17 _ _ _ Shared03.fact651 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1039 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact622 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1040 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact652 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1041 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact642 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1042 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1043 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1044 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1045 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1046 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact680 Shared03.fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1047 : ¬(CompactSpace (sp24)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1048 : LocallyCompactSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact677 Shared03.fact631 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1049 : PrespectralSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact678 Shared03.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1050 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact607 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1051 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic17 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1053 : ¬(Finite (sp24)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1054 : ¬(Countable (sp24)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1055 : FirstCountableTopology (sp24) :=
  propLogic23 _ _ _ Shared00.fact338 Shared03.fact628 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1056 : ¬(SecondCountableTopology (sp24)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1057 : BaireSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact664 Shared03.fact604 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1058 : T0Space (sp24) :=
  propLogic23 _ _ _ Shared02.fact686 Shared03.fact647 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1059 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic18 _ _ fact199 («conditional_rule.closed-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1060 : Nonempty (sp63) := by
  have h2153 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2153
  have h2154 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2154
  have h2152 : Nonempty (sp63) := inferInstance
  exact h2152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1061 : Nonempty (sp19) := by
  have h2155 : Nonempty (sp63) := condition1060
  let : Nonempty (sp63) := h2155
  have h2151 : Nonempty (sp19) := inferInstance
  exact h2151
private theorem fact1062 : ¬(T1Space (sp4)) :=
  have _h2156 : Nonempty (sp19) := condition1061
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact1063 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2159 : Nonempty (sp19) := condition1061
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact1064 : ¬(T2Space (sp4)) :=
  have _h2162 : Nonempty (sp19) := condition1061
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact1065 : TopologyByExample.DSpace (sp4) :=
  propLogic24 _ _ fact203 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1066 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic18 _ _ fact204 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1067 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic18 _ _ fact205 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1068 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic14 _ _ fact206 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1069 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic27 _ _ _ fact207 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1070 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic18 _ _ fact208 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1071 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic18 _ _ fact209 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1072 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic24 _ _ fact210 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1073 : ¬(CompactSpace (sp4)) :=
  propLogic18 _ _ fact211 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1074 : LocallyCompactSpace (sp4) :=
  propLogic24 _ _ fact212 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1075 : PrespectralSpace (sp4) :=
  propLogic24 _ _ fact213 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1076 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic18 _ _ fact214 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1077 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic18 _ _ fact215 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1078 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2191 : Nonempty (sp19) := condition1061
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1079 : ¬(Finite (sp4)) :=
  propLogic18 _ _ fact217 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1080 : ¬(Countable (sp4)) :=
  propLogic18 _ _ fact221 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1081 : FirstCountableTopology (sp4) :=
  propLogic24 _ _ fact223 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1082 : ¬(SecondCountableTopology (sp4)) :=
  propLogic18 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1083 : BaireSpace (sp4) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1084 : T0Space (sp4) :=
  propLogic24 _ _ fact227 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1085 : TopologyByExample.TDSpace (sp22) :=
  propLogic24 _ _ fact253 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1086 : Nonempty (sp50) := by
  have h2209 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2209
  have h2208 : Nonempty (sp50) := inferInstance
  exact h2208
private theorem fact1087 : ¬(T1Space (sp22)) :=
  have _h2210 : Nonempty (sp50) := condition1086
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2213 : Nonempty (sp50) := condition1086
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1089 : ¬(T2Space (sp22)) :=
  have _h2216 : Nonempty (sp50) := condition1086
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1090 : TopologyByExample.DSpace (sp22) :=
  propLogic24 _ _ fact257 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1091 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic18 _ _ fact258 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1092 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic18 _ _ fact259 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic14 _ _ fact260 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic27 _ _ _ fact261 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic18 _ _ fact262 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic18 _ _ fact263 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1097 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic24 _ _ fact264 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1098 : ¬(CompactSpace (sp22)) :=
  propLogic18 _ _ fact265 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1099 : LocallyCompactSpace (sp22) :=
  propLogic24 _ _ fact266 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1100 : PrespectralSpace (sp22) :=
  propLogic24 _ _ fact267 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1101 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic18 _ _ fact268 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic18 _ _ fact269 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2245 : Nonempty (sp50) := condition1086
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1104 : ¬(Finite (sp22)) :=
  propLogic18 _ _ fact271 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1105 : ¬(Countable (sp22)) :=
  propLogic18 _ _ fact272 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1106 : FirstCountableTopology (sp22) :=
  propLogic24 _ _ fact273 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1107 : ¬(SecondCountableTopology (sp22)) :=
  propLogic18 _ _ fact274 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1108 : BaireSpace (sp22) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1109 : T0Space (sp22) :=
  propLogic24 _ _ fact276 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1110 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic16 _ _ _ Shared03.fact235 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : ¬(T1Space (sp43)) :=
  propLogic16 _ _ _ Shared03.fact876 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1112 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic16 _ _ _ Shared03.fact872 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1113 : ¬(T2Space (sp43)) :=
  propLogic16 _ _ _ Shared03.fact877 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1114 : TopologyByExample.DSpace (sp43) :=
  propLogic22 _ _ _ Shared02.fact682 Shared03.fact869 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1115 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic22 _ _ _ Shared00.fact344 Shared03.fact878 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1116 : TopologyByExample.SoberSpace (sp43) :=
  propLogic22 _ _ _ Shared00.fact342 Shared03.fact875 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic20 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1118 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic20 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic20 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1120 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic20 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1121 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic22 _ _ _ Shared02.fact680 Shared03.fact181 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1122 : ¬(CompactSpace (sp43)) :=
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : LocallyCompactSpace (sp43) :=
  propLogic22 _ _ _ Shared02.fact677 Shared03.fact213 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : PrespectralSpace (sp43) :=
  propLogic22 _ _ _ Shared02.fact678 Shared03.fact868 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic16 _ _ _ Shared03.fact160 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1127 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic16 _ _ _ Shared03.fact879 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : ¬(Finite (sp43)) :=
  propLogic20 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1129 : ¬(Countable (sp43)) :=
  propLogic20 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : FirstCountableTopology (sp43) :=
  propLogic22 _ _ _ Shared00.fact338 Shared03.fact871 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : ¬(SecondCountableTopology (sp43)) :=
  propLogic20 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : BaireSpace (sp43) :=
  propLogic22 _ _ _ Shared02.fact664 Shared03.fact866 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : T0Space (sp43) :=
  propLogic22 _ _ _ Shared02.fact686 Shared03.fact241 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : TopologyByExample.TDSpace (sp61) :=
  propLogic42 _ _ _ Shared00.fact318 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1135 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2311 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2311
private theorem fact1136 : ¬(T1Space (sp61)) :=
  have _h2310 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2312 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic16 _ _ _ Shared03.fact781 («conditional_rule.product-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1137 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2315 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2316 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic56 _ _ _ Shared02.fact328 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1138 : ¬(T2Space (sp61)) :=
  have _h2319 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2320 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic16 _ _ _ Shared02.fact335 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1139 : TopologyByExample.DSpace (sp61) :=
  propLogic42 _ _ _ Shared02.fact682 Shared03.fact531 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1140 : TopologyByExample.SoberSpace (sp61) :=
  propLogic42 _ _ _ Shared00.fact342 Shared03.fact532 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1141 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic3 _ _ fact1140 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact1142 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h2329 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2330 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic20 _ _ _ Shared00.fact317 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1143 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h2333 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2334 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic57 _ _ _ _ _ Shared00.fact340 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1144 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h2337 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2338 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic20 _ _ _ Shared00.fact320 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1145 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h2341 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2342 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic20 _ _ _ Shared00.fact319 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1146 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic42 _ _ _ Shared02.fact680 Shared03.fact549 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1147 : ¬(CompactSpace (sp61)) :=
  have _h2347 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2348 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1148 : LocallyCompactSpace (sp61) :=
  propLogic42 _ _ _ Shared02.fact677 Shared03.fact529 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1149 : PrespectralSpace (sp61) :=
  propLogic42 _ _ _ Shared02.fact678 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1150 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h2355 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2356 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic55 _ _ _ _ _ Shared03.fact539 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1151 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h2359 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2360 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic16 _ _ _ Shared03.fact771 («conditional_rule.product-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1152 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2363 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2364 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic16 _ _ _ Shared02.fact338 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1153 : ¬(Finite (sp61)) :=
  have _h2367 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2368 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic16 _ _ _ Shared02.fact326 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1154 : ¬(Countable (sp61)) :=
  have _h2371 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2372 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic20 _ _ _ Shared00.fact335 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1155 : FirstCountableTopology (sp61) :=
  propLogic42 _ _ _ Shared00.fact338 Shared03.fact559 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1156 : ¬(SecondCountableTopology (sp61)) :=
  have _h2377 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic5 _ _ Shared00.fact341 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1157 : BaireSpace (sp61) :=
  have _h2380 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2381 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1135
  propLogic86 _ _ _ _ _ _ _ Shared02.fact664 Shared03.fact529 Shared03.fact533 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1158 : T0Space (sp61) :=
  propLogic42 _ _ _ Shared02.fact686 Shared03.fact572 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1159 : TopologyByExample.TDSpace (sp63) :=
  propLogic42 _ _ _ Shared00.fact318 Shared03.fact644 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1160 : T1Space (sp63) :=
  propLogic42 _ _ _ Shared02.fact672 Shared03.fact589 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1161 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2390 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2391 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic56 _ _ _ Shared03.fact629 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1162 : ¬(T2Space (sp63)) :=
  have _h2394 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2395 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic16 _ _ _ Shared03.fact650 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1163 : TopologyByExample.SoberSpace (sp63) :=
  propLogic42 _ _ _ Shared00.fact342 Shared03.fact602 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1164 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact1165 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2402 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2403 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic16 _ _ _ Shared03.fact592 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1166 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2406 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2407 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic60 _ _ _ _ _ Shared03.fact634 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1167 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2410 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic16 _ _ _ Shared03.fact590 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1168 : ¬(Finite (sp63)) :=
  have _h2414 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2415 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic16 _ _ _ Shared03.fact623 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1169 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic17 _ _ _ Shared01.fact676 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1170 : ¬(T1Space (sp29)) :=
  propLogic17 _ _ _ Shared01.fact679 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1171 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic17 _ _ _ Shared01.fact669 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1172 : ¬(T2Space (sp29)) :=
  propLogic17 _ _ _ Shared01.fact681 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1173 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic17 _ _ _ Shared01.fact658 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1174 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic17 _ _ _ Shared01.fact682 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1175 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic17 _ _ _ Shared01.fact675 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1176 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic13 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1177 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic13 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1178 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic13 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1179 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic13 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1180 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact680 Shared01.fact653 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1181 : ¬(CompactSpace (sp29)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1182 : LocallyCompactSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact677 Shared01.fact670 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1183 : PrespectralSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact678 Shared01.fact650 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1184 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic23 _ _ _ Shared00.fact324 Shared01.fact645 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic13 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1186 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic17 _ _ _ Shared01.fact689 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1187 : ¬(Finite (sp29)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1188 : ¬(Countable (sp29)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1189 : FirstCountableTopology (sp29) :=
  propLogic23 _ _ _ Shared00.fact338 Shared01.fact665 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1190 : ¬(SecondCountableTopology (sp29)) :=
  propLogic13 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1191 : BaireSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact664 Shared01.fact640 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1192 : T0Space (sp29) :=
  propLogic23 _ _ _ Shared02.fact686 Shared01.fact677 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1193 : TopologyByExample.TDSpace (sp59) :=
  propLogic22 _ _ _ Shared00.fact318 Shared03.fact643 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1194 : ¬(T1Space (sp59)) :=
  propLogic16 _ _ _ Shared03.fact648 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1195 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact682 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1196 : ¬(T2Space (sp59)) :=
  propLogic16 _ _ _ Shared03.fact693 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1197 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact621 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1198 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact640 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1199 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact641 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1200 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic20 _ _ _ Shared00.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1201 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact678 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1202 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic20 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1203 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic20 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1204 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact680 Shared03.fact616 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1205 : ¬(CompactSpace (sp59)) :=
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1206 : LocallyCompactSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact677 Shared03.fact615 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1207 : PrespectralSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact678 Shared03.fact612 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1208 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic22 _ _ _ Shared00.fact324 Shared00.fact186 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1209 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1210 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact701 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1211 : ¬(Finite (sp59)) :=
  propLogic16 _ _ _ Shared03.fact679 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1212 : ¬(Countable (sp59)) :=
  propLogic16 _ _ _ Shared03.fact675 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1213 : FirstCountableTopology (sp59) :=
  propLogic22 _ _ _ Shared00.fact338 Shared03.fact625 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1214 : ¬(SecondCountableTopology (sp59)) :=
  propLogic16 _ _ _ Shared03.fact637 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1215 : BaireSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact664 Shared03.fact599 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1216 : T0Space (sp59) :=
  propLogic22 _ _ _ Shared02.fact686 Shared03.fact639 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1217 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic18 _ _ fact325 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1218 : Nonempty (sp52) := by
  have h2517 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2517
  have h2516 : Nonempty (sp52) := inferInstance
  exact h2516
private theorem fact1219 : ¬(T1Space (sp23)) :=
  have _h2518 : Nonempty (sp52) := condition1218
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1220 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2521 : Nonempty (sp52) := condition1218
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1221 : ¬(T2Space (sp23)) :=
  have _h2524 : Nonempty (sp52) := condition1218
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1222 : TopologyByExample.DSpace (sp23) :=
  propLogic24 _ _ fact329 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1223 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic18 _ _ fact330 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1224 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic18 _ _ fact331 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1225 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic14 _ _ fact332 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1226 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic27 _ _ _ fact333 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1227 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic18 _ _ fact334 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1228 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic18 _ _ fact335 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1229 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic24 _ _ fact336 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1230 : ¬(CompactSpace (sp23)) :=
  propLogic18 _ _ fact337 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1231 : LocallyCompactSpace (sp23) :=
  propLogic24 _ _ fact338 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1232 : PrespectralSpace (sp23) :=
  propLogic24 _ _ fact339 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1233 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic24 _ _ fact340 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1234 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic18 _ _ fact341 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1235 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2553 : Nonempty (sp52) := condition1218
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1236 : ¬(Finite (sp23)) :=
  propLogic18 _ _ fact343 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1237 : ¬(Countable (sp23)) :=
  propLogic18 _ _ fact344 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1238 : FirstCountableTopology (sp23) :=
  propLogic24 _ _ fact345 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1239 : ¬(SecondCountableTopology (sp23)) :=
  propLogic18 _ _ fact346 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1240 : BaireSpace (sp23) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1241 : T0Space (sp23) :=
  propLogic24 _ _ fact348 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1242 : TopologyByExample.TDSpace (sp55) :=
  propLogic24 _ _ fact373 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1243 : Nonempty (sp69) := by
  have h2571 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2571
  have h2570 : Nonempty (sp69) := inferInstance
  exact h2570
private theorem fact1244 : ¬(T1Space (sp55)) :=
  have _h2572 : Nonempty (sp69) := condition1243
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2575 : Nonempty (sp69) := condition1243
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1246 : ¬(T2Space (sp55)) :=
  have _h2578 : Nonempty (sp69) := condition1243
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1247 : TopologyByExample.DSpace (sp55) :=
  propLogic24 _ _ fact377 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1248 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic18 _ _ fact378 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1249 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic18 _ _ fact379 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic14 _ _ fact380 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1251 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic27 _ _ _ fact381 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1252 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic18 _ _ fact382 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1253 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic18 _ _ fact383 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1254 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic24 _ _ fact384 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1255 : ¬(CompactSpace (sp55)) :=
  propLogic18 _ _ fact385 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1256 : LocallyCompactSpace (sp55) :=
  propLogic24 _ _ fact386 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1257 : PrespectralSpace (sp55) :=
  propLogic24 _ _ fact387 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1258 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic24 _ _ fact388 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1259 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic18 _ _ fact389 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1260 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2607 : Nonempty (sp69) := condition1243
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1261 : ¬(Finite (sp55)) :=
  propLogic18 _ _ fact391 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1262 : ¬(Countable (sp55)) :=
  propLogic18 _ _ fact392 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1263 : FirstCountableTopology (sp55) :=
  propLogic24 _ _ fact393 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1264 : ¬(SecondCountableTopology (sp55)) :=
  propLogic18 _ _ fact394 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1265 : BaireSpace (sp55) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1266 : T0Space (sp55) :=
  propLogic24 _ _ fact396 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1267 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1268 : ¬(T1Space (sp65)) :=
  propLogic16 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1269 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1270 : ¬(T2Space (sp65)) :=
  propLogic16 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1271 : TopologyByExample.DSpace (sp65) :=
  propLogic22 _ _ _ Shared02.fact682 Shared03.fact384 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1272 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic22 _ _ _ Shared00.fact344 Shared03.fact386 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1273 : TopologyByExample.SoberSpace (sp65) :=
  propLogic22 _ _ _ Shared00.fact342 Shared03.fact385 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1274 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic16 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1275 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic20 _ _ _ Shared00.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1276 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic20 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1277 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic20 _ _ _ Shared00.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1278 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic22 _ _ _ Shared02.fact680 Shared03.fact180 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1279 : ¬(CompactSpace (sp65)) :=
  propLogic20 _ _ _ Shared02.fact668 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1280 : LocallyCompactSpace (sp65) :=
  propLogic22 _ _ _ Shared02.fact677 Shared03.fact179 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1281 : PrespectralSpace (sp65) :=
  propLogic22 _ _ _ Shared02.fact678 Shared03.fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1282 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic22 _ _ _ Shared00.fact324 Shared03.fact388 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1284 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1285 : ¬(Finite (sp65)) :=
  propLogic16 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1286 : ¬(Countable (sp65)) :=
  propLogic20 _ _ _ Shared00.fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1287 : FirstCountableTopology (sp65) :=
  propLogic22 _ _ _ Shared00.fact338 Shared03.fact392 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1288 : ¬(SecondCountableTopology (sp65)) :=
  propLogic20 _ _ _ Shared00.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1289 : BaireSpace (sp65) :=
  propLogic22 _ _ _ Shared02.fact664 Shared03.fact387 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1290 : T0Space (sp65) :=
  propLogic22 _ _ _ Shared02.fact686 Shared03.fact240 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1291 : TopologyByExample.TDSpace (sp33) :=
  propLogic24 _ _ fact1193 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1292 : Nonempty (sp59) := by
  have h2673 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2673
  have h2672 : Nonempty (sp59) := inferInstance
  exact h2672
private theorem fact1293 : ¬(T1Space (sp33)) :=
  have _h2674 : Nonempty (sp59) := condition1292
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1294 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2677 : Nonempty (sp59) := condition1292
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1295 : ¬(T2Space (sp33)) :=
  have _h2680 : Nonempty (sp59) := condition1292
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1296 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic18 _ _ fact1197 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1297 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ fact1198 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1298 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ fact1199 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1299 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic18 _ _ fact1200 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1300 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic18 _ _ fact1201 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1301 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ fact1202 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1302 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ fact1203 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1303 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic24 _ _ fact1204 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1304 : CompactSpace (sp33) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1305 : LocallyCompactSpace (sp33) :=
  propLogic24 _ _ fact1206 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1306 : PrespectralSpace (sp33) :=
  propLogic24 _ _ fact1207 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1307 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic24 _ _ fact1208 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ fact1209 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2709 : Nonempty (sp59) := condition1292
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1310 : ¬(Finite (sp33)) :=
  propLogic18 _ _ fact1211 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1311 : ¬(Countable (sp33)) :=
  propLogic18 _ _ fact1212 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1312 : FirstCountableTopology (sp33) :=
  propLogic24 _ _ fact1213 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1313 : ¬(SecondCountableTopology (sp33)) :=
  propLogic18 _ _ fact1214 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1314 : BaireSpace (sp33) :=
  propLogic24 _ _ fact1215 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1315 : T0Space (sp33) :=
  propLogic24 _ _ fact1216 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1316 : TopologyByExample.TDSpace (sp68) :=
  propLogic24 _ _ Shared00.fact318 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OmegaOne)))
private theorem fact1317 : ¬(T1Space (sp68)) :=
  have _h2726 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h2729 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1319 : ¬(T2Space (sp68)) :=
  have _h2732 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact1320 : TopologyByExample.DSpace (sp68) :=
  propLogic24 _ _ Shared02.fact682 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1321 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic24 _ _ Shared00.fact344 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact1322 : TopologyByExample.SoberSpace (sp68) :=
  propLogic24 _ _ Shared00.fact342 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic18 _ _ Shared00.fact317 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OmegaOne)))
private theorem fact1324 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic18 _ _ Shared00.fact340 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact1325 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic18 _ _ Shared00.fact320 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1326 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic18 _ _ Shared00.fact319 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1327 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic24 _ _ Shared02.fact680 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1328 : CompactSpace (sp68) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1329 : LocallyCompactSpace (sp68) :=
  propLogic24 _ _ Shared02.fact677 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1330 : PrespectralSpace (sp68) :=
  propLogic24 _ _ Shared02.fact678 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact1331 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic24 _ _ Shared00.fact324 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact1332 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic18 _ _ Shared00.fact339 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact1333 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h2761 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact1334 : ¬(Finite (sp68)) :=
  propLogic18 _ _ Shared00.fact337 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1335 : ¬(Countable (sp68)) :=
  propLogic18 _ _ Shared00.fact335 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1336 : FirstCountableTopology (sp68) :=
  propLogic24 _ _ Shared00.fact338 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1337 : ¬(SecondCountableTopology (sp68)) :=
  propLogic18 _ _ Shared00.fact341 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1338 : BaireSpace (sp68) :=
  propLogic24 _ _ Shared02.fact664 («conditional_rule.open-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact1339 : T0Space (sp68) :=
  propLogic24 _ _ Shared02.fact686 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact1340 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic18 _ _ fact447 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1341 : ¬(T1Space (sp17)) :=
  have _h2778 : Nonempty (sp44) := condition486
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2781 : Nonempty (sp44) := condition486
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1343 : ¬(T2Space (sp17)) :=
  have _h2784 : Nonempty (sp44) := condition486
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1344 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic18 _ _ fact455 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1345 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic18 _ _ fact457 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1346 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic18 _ _ fact459 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1347 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic14 _ _ fact460 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1348 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic27 _ _ _ fact461 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1349 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic18 _ _ fact462 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1350 : TopologyByExample.CSpace (sp17) :=
  propLogic24 _ _ fact464 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1351 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic24 _ _ fact466 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1352 : ¬(CompactSpace (sp17)) :=
  propLogic18 _ _ fact467 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1353 : LocallyCompactSpace (sp17) :=
  propLogic24 _ _ fact469 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1354 : ¬(PrespectralSpace (sp17)) :=
  propLogic18 _ _ fact470 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1355 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic24 _ _ fact471 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1356 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic18 _ _ fact472 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1357 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2813 : Nonempty (sp44) := condition486
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1358 : ¬(Finite (sp17)) :=
  propLogic18 _ _ fact476 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1359 : ¬(Countable (sp17)) :=
  propLogic18 _ _ fact477 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1360 : FirstCountableTopology (sp17) :=
  propLogic24 _ _ fact479 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1361 : SecondCountableTopology (sp17) :=
  propLogic24 _ _ fact481 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1362 : BaireSpace (sp17) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1363 : T0Space (sp17) :=
  propLogic24 _ _ fact483 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1364 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact910 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1365 : ¬(T1Space (sp35)) :=
  propLogic16 _ _ _ fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic16 _ _ _ fact451 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1367 : ¬(T2Space (sp35)) :=
  propLogic16 _ _ _ fact453 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1368 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic16 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic16 _ _ _ fact456 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic16 _ _ _ fact458 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic20 _ _ _ Shared03.fact883 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic16 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact887 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1374 : TopologyByExample.CSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact889 fact463 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1375 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact900 fact465 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1376 : CompactSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact897 fact562 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1377 : LocallyCompactSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact890 fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1378 : ¬(PrespectralSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1379 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact1119 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic20 _ _ _ Shared00.fact1209 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic16 _ _ _ fact473 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1382 : ¬(Finite (sp35)) :=
  propLogic16 _ _ _ fact475 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1383 : ¬(Countable (sp35)) :=
  propLogic20 _ _ _ Shared03.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1384 : FirstCountableTopology (sp35) :=
  propLogic22 _ _ _ Shared03.fact903 fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1385 : SecondCountableTopology (sp35) :=
  propLogic22 _ _ _ Shared03.fact881 fact480 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1386 : BaireSpace (sp66) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact1387 : BaireSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact1117 fact1386 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1388 : T0Space (sp35) :=
  propLogic22 _ _ _ Shared03.fact880 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp66)))
private theorem fact1389 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact1110 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1390 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic16 _ _ _ fact1389 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1391 : ¬(T1Space (sp9)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1392 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1393 : ¬(T2Space (sp9)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1394 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic16 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1395 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic16 _ _ _ fact1394 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1396 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic16 _ _ _ fact456 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1397 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic16 _ _ _ fact1396 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1398 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic16 _ _ _ fact458 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1399 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic16 _ _ _ fact1398 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1400 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic20 _ _ _ Shared03.fact1087 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic16 _ _ _ fact1400 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1402 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic16 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1403 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic16 _ _ _ fact1402 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1404 : TopologyByExample.BSpace (sp39) :=
  propLogic22 _ _ _ Shared03.fact1089 fact523 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1405 : TopologyByExample.BSpace (sp9) :=
  propLogic22 _ _ _ Shared03.fact1035 fact1404 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1406 : TopologyByExample.CSpace (sp39) :=
  propLogic22 _ _ _ Shared03.fact1091 fact463 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1407 : TopologyByExample.CSpace (sp9) :=
  propLogic22 _ _ _ Shared03.fact1057 fact1406 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1408 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic22 _ _ _ Shared03.fact1100 fact465 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1409 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic22 _ _ _ Shared03.fact1040 fact1408 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1410 : ¬(CompactSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1411 : LocallyCompactSpace (sp39) :=
  propLogic22 _ _ _ Shared03.fact1099 fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1412 : LocallyCompactSpace (sp9) :=
  propLogic22 _ _ _ Shared03.fact1039 fact1411 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1413 : PrespectralSpace (sp39) :=
  propLogic22 _ _ _ Shared03.fact1097 fact533 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1414 : PrespectralSpace (sp9) :=
  propLogic22 _ _ _ Shared03.fact1036 fact1413 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1415 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic22 _ _ _ Shared03.fact1094 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1416 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic22 _ _ _ Shared03.fact1093 fact1415 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1417 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1418 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1419 : ¬(Finite (sp9)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1420 : ¬(Countable (sp39)) :=
  propLogic20 _ _ _ Shared03.fact1086 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1421 : ¬(Countable (sp9)) :=
  propLogic16 _ _ _ fact1420 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1422 : FirstCountableTopology (sp39) :=
  propLogic22 _ _ _ Shared03.fact1104 fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1423 : FirstCountableTopology (sp9) :=
  propLogic22 _ _ _ Shared03.fact1045 fact1422 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1424 : SecondCountableTopology (sp39) :=
  propLogic22 _ _ _ Shared03.fact1085 fact480 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1425 : SecondCountableTopology (sp9) :=
  propLogic22 _ _ _ Shared03.fact1063 fact1424 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1426 : BaireSpace (sp39) :=
  propLogic22 _ _ _ Shared00.fact473 fact1386 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1427 : BaireSpace (sp9) :=
  propLogic22 _ _ _ Shared03.fact1116 fact1426 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1428 : T0Space (sp39) :=
  propLogic22 _ _ _ Shared03.fact1084 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1429 : T0Space (sp9) :=
  propLogic22 _ _ _ Shared03.fact1070 fact1428 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1430 : ¬(T1Space (sp39)) :=
  propLogic16 _ _ _ fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1431 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic16 _ _ _ fact451 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1432 : ¬(T2Space (sp39)) :=
  propLogic16 _ _ _ fact453 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1433 : CompactSpace (sp39) :=
  propLogic22 _ _ _ Shared02.fact711 fact562 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic20 _ _ _ Shared00.fact484 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic16 _ _ _ fact473 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1436 : ¬(Finite (sp39)) :=
  propLogic16 _ _ _ fact475 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp66)))
private theorem fact1437 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic18 _ _ fact576 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1438 : Nonempty (CofiniteTopology ℕ) := by
  have h2979 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2979
  have h2978 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2979
    exact (inferInstance))
  exact h2978
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1439 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2981 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2981
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1440 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2980 : Nonempty (CofiniteTopology ℕ) := condition1438
  let : Nonempty (CofiniteTopology ℕ) := h2980
  have h2982 : Nonempty TopologyByExample.NatTopScottSpace := condition1439
  let : Nonempty TopologyByExample.NatTopScottSpace := h2982
  have h2977 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2977
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1441 : Nonempty (sp8) := by
  have h2983 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1440
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2983
  have h2976 : Nonempty (sp8) := inferInstance
  exact h2976
private theorem fact1442 : ¬(T1Space (sp1)) :=
  have _h2984 : Nonempty (sp8) := condition1441
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1443 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h2987 : Nonempty (sp8) := condition1441
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1444 : ¬(T2Space (sp1)) :=
  have _h2990 : Nonempty (sp8) := condition1441
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1445 : TopologyByExample.DSpace (sp1) :=
  propLogic24 _ _ fact580 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1446 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic18 _ _ fact581 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1447 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic18 _ _ fact582 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1448 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ fact583 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1449 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic27 _ _ _ fact584 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1450 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic18 _ _ fact585 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1451 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic18 _ _ fact586 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1452 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic24 _ _ fact587 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1453 : ¬(CompactSpace (sp1)) :=
  propLogic18 _ _ fact588 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1454 : LocallyCompactSpace (sp1) :=
  propLogic24 _ _ fact589 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1455 : PrespectralSpace (sp1) :=
  propLogic24 _ _ fact590 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1456 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic18 _ _ fact591 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1457 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic18 _ _ fact592 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1458 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3019 : Nonempty (sp8) := condition1441
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1459 : ¬(Finite (sp1)) :=
  propLogic18 _ _ fact594 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1460 : Countable (sp1) :=
  propLogic24 _ _ fact595 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1461 : FirstCountableTopology (sp1) :=
  propLogic24 _ _ fact596 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1462 : SecondCountableTopology (sp1) :=
  propLogic24 _ _ fact597 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1463 : BaireSpace (sp1) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1464 : T0Space (sp1) :=
  propLogic24 _ _ fact599 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1465 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1466 : ¬(T1Space (sp6)) :=
  propLogic20 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1468 : ¬(T2Space (sp6)) :=
  propLogic20 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1469 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic16 _ _ _ Shared03.fact1147 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1470 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic16 _ _ _ Shared03.fact1177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1471 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic16 _ _ _ Shared03.fact1170 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1472 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic20 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1473 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic22 _ _ _ Shared03.fact394 Shared03.fact1163 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1474 : TopologyByExample.BSpace (sp25) :=
  propLogic23 _ _ _ Shared01.fact357 fact637 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1475 : TopologyByExample.BSpace (sp6) :=
  propLogic22 _ _ _ Shared03.fact177 fact1474 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1476 : TopologyByExample.CSpace (sp25) :=
  propLogic23 _ _ _ Shared01.fact359 Shared03.fact1160 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1477 : TopologyByExample.CSpace (sp6) :=
  propLogic22 _ _ _ Shared03.fact178 fact1476 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1478 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic22 _ _ _ Shared03.fact180 Shared03.fact1142 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1479 : ¬(CompactSpace (sp6)) :=
  propLogic16 _ _ _ Shared03.fact1133 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1480 : LocallyCompactSpace (sp6) :=
  propLogic22 _ _ _ Shared03.fact179 Shared03.fact1156 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1481 : PrespectralSpace (sp6) :=
  propLogic22 _ _ _ Shared03.fact389 Shared03.fact1137 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1482 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic16 _ _ _ Shared03.fact1131 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1483 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic16 _ _ _ Shared03.fact1158 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1484 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1485 : ¬(Finite (sp6)) :=
  propLogic20 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1486 : Countable (sp6) :=
  propLogic22 _ _ _ Shared03.fact192 Shared03.fact1145 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1487 : FirstCountableTopology (sp6) :=
  propLogic22 _ _ _ Shared03.fact392 Shared03.fact1152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1488 : SecondCountableTopology (sp6) :=
  propLogic22 _ _ _ Shared03.fact391 Shared03.fact1166 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1489 : BaireSpace (sp6) :=
  propLogic22 _ _ _ Shared03.fact387 Shared03.fact1129 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1490 : T0Space (sp6) :=
  propLogic22 _ _ _ Shared03.fact240 Shared03.fact1172 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1491 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic13 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1492 : ¬(T1Space (sp28)) :=
  propLogic13 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1493 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic13 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1494 : ¬(T2Space (sp28)) :=
  propLogic13 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1495 : TopologyByExample.DSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact384 Shared03.fact1161 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1496 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact386 Shared00.fact719 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1497 : TopologyByExample.SoberSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact385 Shared00.fact706 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1498 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic13 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1499 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact394 Shared03.fact1162 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1500 : TopologyByExample.BSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact177 fact637 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1501 : TopologyByExample.CSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact178 Shared03.fact1160 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1502 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact180 Shared03.fact1141 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1503 : ¬(CompactSpace (sp28)) :=
  propLogic17 _ _ _ Shared03.fact1132 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1504 : LocallyCompactSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact179 Shared03.fact1155 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1505 : PrespectralSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact389 Shared03.fact1136 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1506 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic17 _ _ _ Shared03.fact1130 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1507 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic17 _ _ _ Shared03.fact1157 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1508 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic13 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1509 : ¬(Finite (sp28)) :=
  propLogic13 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1510 : Countable (sp28) :=
  propLogic23 _ _ _ Shared03.fact192 Shared03.fact1144 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1511 : FirstCountableTopology (sp28) :=
  propLogic23 _ _ _ Shared03.fact392 Shared03.fact1151 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1512 : SecondCountableTopology (sp28) :=
  propLogic23 _ _ _ Shared03.fact391 Shared03.fact1165 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1513 : BaireSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact387 Shared03.fact1128 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1514 : T0Space (sp28) :=
  propLogic23 _ _ _ Shared03.fact240 Shared03.fact1171 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact1515 : TopologyByExample.TDSpace (sp25) :=
  propLogic23 _ _ _ Shared01.fact376 Shared00.fact708 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1516 : AlexandrovDiscrete (sp25) :=
  propLogic23 _ _ _ Shared03.fact1138 fact670 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp58)))
private theorem fact1517 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic18 _ _ fact674 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1518 : Nonempty (sp36) := by
  have h3141 : Nonempty TopologyByExample.NatTopScottSpace := condition1439
  let : Nonempty TopologyByExample.NatTopScottSpace := h3141
  have h3140 : Nonempty (sp36) := inferInstance
  exact h3140
private theorem fact1519 : ¬(T1Space (sp11)) :=
  have _h3142 : Nonempty (sp36) := condition1518
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1520 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h3145 : Nonempty (sp36) := condition1518
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1521 : ¬(T2Space (sp11)) :=
  have _h3148 : Nonempty (sp36) := condition1518
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1522 : TopologyByExample.DSpace (sp11) :=
  propLogic24 _ _ fact678 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1523 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic18 _ _ fact679 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1524 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic18 _ _ fact680 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1525 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ fact681 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1526 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic27 _ _ _ fact682 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1527 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic18 _ _ fact683 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1528 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic18 _ _ fact684 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1529 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic24 _ _ fact685 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1530 : CompactSpace (sp11) :=
  propLogic24 _ _ fact686 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1531 : LocallyCompactSpace (sp11) :=
  propLogic24 _ _ fact687 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1532 : PrespectralSpace (sp11) :=
  propLogic24 _ _ fact688 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1533 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic18 _ _ fact689 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1534 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic18 _ _ fact690 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1535 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h3177 : Nonempty (sp36) := condition1518
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1536 : ¬(Finite (sp11)) :=
  propLogic18 _ _ fact692 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1537 : Countable (sp11) :=
  propLogic24 _ _ fact693 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1538 : FirstCountableTopology (sp11) :=
  propLogic24 _ _ fact694 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1539 : SecondCountableTopology (sp11) :=
  propLogic24 _ _ fact695 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1540 : BaireSpace (sp11) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1541 : T0Space (sp11) :=
  propLogic24 _ _ fact697 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1542 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic16 _ _ _ Shared03.fact864 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1543 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1159 Shared03.fact873 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1544 : TopologyByExample.BSpace (sp31) :=
  propLogic22 _ _ _ Shared01.fact357 Shared03.fact865 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1545 : TopologyByExample.CSpace (sp31) :=
  propLogic22 _ _ _ Shared01.fact359 Shared03.fact867 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1546 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1140 Shared03.fact181 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1547 : CompactSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1275 Shared03.fact166 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1548 : LocallyCompactSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1139 Shared03.fact213 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1549 : PrespectralSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1135 Shared03.fact868 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1550 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic16 _ _ _ Shared03.fact218 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1551 : ¬(Finite (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1148 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1552 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic13 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1553 : ¬(T1Space (sp12)) :=
  propLogic13 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1554 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic13 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1555 : ¬(T2Space (sp12)) :=
  propLogic13 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1556 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic16 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1557 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic17 _ _ _ fact1556 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1558 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic16 _ _ _ fact456 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1559 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic17 _ _ _ fact1558 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1560 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic16 _ _ _ fact458 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1561 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic17 _ _ _ fact1560 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1562 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic13 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1563 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic16 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1564 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic17 _ _ _ fact1563 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1565 : TopologyByExample.BSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact1035 fact523 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1566 : TopologyByExample.BSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact177 fact1565 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1567 : TopologyByExample.CSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact1057 fact463 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1568 : TopologyByExample.CSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact178 fact1567 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1569 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact1040 fact465 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1570 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact180 fact1569 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1571 : ¬(CompactSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1572 : ¬(CompactSpace (sp12)) :=
  propLogic17 _ _ _ fact1571 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1573 : LocallyCompactSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact1039 fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1574 : LocallyCompactSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact179 fact1573 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1575 : PrespectralSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact1036 fact533 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1576 : PrespectralSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact389 fact1575 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1577 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact1093 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1578 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact388 fact1577 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1579 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1580 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic17 _ _ _ fact1579 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1581 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic13 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1582 : ¬(Finite (sp12)) :=
  propLogic13 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1583 : Countable (sp45) :=
  propLogic22 _ _ _ Shared03.fact1062 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1584 : Countable (sp12) :=
  propLogic23 _ _ _ Shared03.fact192 fact1583 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1585 : FirstCountableTopology (sp45) :=
  propLogic22 _ _ _ Shared03.fact1045 fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1586 : FirstCountableTopology (sp12) :=
  propLogic23 _ _ _ Shared03.fact392 fact1585 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1587 : SecondCountableTopology (sp45) :=
  propLogic22 _ _ _ Shared03.fact1063 fact480 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1588 : SecondCountableTopology (sp12) :=
  propLogic23 _ _ _ Shared03.fact391 fact1587 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1589 : BaireSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact1116 fact1386 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1590 : BaireSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact387 fact1589 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1591 : T0Space (sp45) :=
  propLogic22 _ _ _ Shared03.fact1070 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1592 : T0Space (sp12) :=
  propLogic23 _ _ _ Shared03.fact240 fact1591 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1593 : TopologyByExample.TDSpace (sp45) :=
  propLogic22 _ _ _ Shared02.fact249 fact723 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1594 : ¬(T1Space (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1596 : ¬(T2Space (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1597 : AlexandrovDiscrete (sp45) :=
  propLogic22 _ _ _ Shared03.fact1034 fact732 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1598 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1599 : ¬(Finite (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact1600 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1601 : ¬(T1Space (sp41)) :=
  propLogic20 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1602 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1603 : ¬(T2Space (sp41)) :=
  propLogic20 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1604 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic16 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1605 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic16 _ _ _ fact456 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1606 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic16 _ _ _ fact458 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1607 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic20 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1608 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic16 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1609 : TopologyByExample.BSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact177 fact523 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1610 : TopologyByExample.CSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact178 fact463 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1611 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact180 fact465 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1612 : CompactSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact165 fact562 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1613 : LocallyCompactSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact179 fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1614 : PrespectralSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact389 fact533 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1615 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact388 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1616 : TopologicalSpace.NoetherianSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact164 fact767 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1617 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1618 : ¬(Finite (sp41)) :=
  propLogic20 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1619 : Countable (sp41) :=
  propLogic22 _ _ _ Shared03.fact192 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1620 : FirstCountableTopology (sp41) :=
  propLogic22 _ _ _ Shared03.fact392 fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1621 : SecondCountableTopology (sp41) :=
  propLogic22 _ _ _ Shared03.fact391 fact480 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1622 : BaireSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact387 fact1386 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact1623 : T0Space (sp41) :=
  propLogic22 _ _ _ Shared03.fact240 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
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
-- 10001000000101100000100: sum(omega-one, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness246 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises246 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  Core.mk_realises 1075217 (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_true fact241) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact252, realises246⟩
-- 11001000000101100000100: sum(omega-one, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness247 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises247 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1075219 : Nat).testBit i.val) :=
  Core.mk_realises 1075219 (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_true fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow247 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075219 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact276, realises247⟩
-- 00000000000101110000100: sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness295 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises295 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  Core.mk_realises 1107968 (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_true fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow295 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact300, realises295⟩
-- 10000000000101110000100: sum(omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness296 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises296 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  Core.mk_realises 1107969 (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_true fact314) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow296 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact324, realises296⟩
-- 00001000000101110000100: sum(omega-one, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness297 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises297 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  Core.mk_realises 1107984 (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow297 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact348, realises297⟩
-- 10001000000101110000100: sum(omega-one, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness298 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises298 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  Core.mk_realises 1107985 (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow298 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact372, realises298⟩
-- 11001000000101110000100: sum(omega-one, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness299 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises299 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  Core.mk_realises 1107987 (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_true fact386) (dec_true fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow299 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)), inferInstance, fact396, realises299⟩
-- 00000000000111110000100: open-extension(sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness305 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact397, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises305 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  Core.mk_realises 1112064 (dec_false fact397) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow305 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact421, realises305⟩
-- 10000000000111110000100: open-extension(sum(omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness306 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact422, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises306 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  Core.mk_realises 1112065 (dec_true fact422) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_true fact436) (dec_true fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow306 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact446, realises306⟩
-- 00000000001101010000110: sum(real-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness393 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact447, fact450, fact452, fact454, fact455, fact457, fact459, fact460, fact461, fact462, fact464, fact466, fact467, fact469, fact470, fact471, fact472, fact474, fact476, fact477, fact479, fact481, fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises393 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  Core.mk_realises 3189760 (dec_false fact447) (dec_false fact450) (dec_false fact452) (dec_false fact454) (dec_false fact455) (dec_false fact457) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_true fact464) (dec_true fact466) (dec_false fact467) (dec_true fact469) (dec_false fact470) (dec_true fact471) (dec_false fact472) (dec_false fact474) (dec_false fact476) (dec_false fact477) (dec_true fact479) (dec_true fact481) (dec_false fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow393 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact483, realises393⟩
-- 00000000001111010000110: open-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness401 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact484, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises401 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  Core.mk_realises 3193856 (dec_false fact484) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_true fact497) (dec_true fact498) (dec_true fact499) (dec_false fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_true fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow401 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact509, realises401⟩
-- 00000000011101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness409 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact510, fact511, fact512, fact513, fact515, fact517, fact519, fact520, fact522, fact525, fact527, fact529, fact530, fact532, fact535, fact537, fact538, fact539, fact540, fact541, fact543, fact545, fact547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises409 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  Core.mk_realises 3206656 (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact515) (dec_false fact517) (dec_false fact519) (dec_false fact520) (dec_false fact522) (dec_true fact525) (dec_true fact527) (dec_true fact529) (dec_false fact530) (dec_true fact532) (dec_true fact535) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact543) (dec_true fact545) (dec_false fact547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow409 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact549, realises409⟩
-- 00000000011111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness417 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises417 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  Core.mk_realises 3210752 (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_true fact561) (dec_true fact564) (dec_true fact565) (dec_true fact566) (dec_true fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_true fact572) (dec_true fact573) (dec_false fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow417 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact575, realises417⟩
-- 00001000000101100001110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness436 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises436 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  Core.mk_realises 3696656 (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_false fact588) (dec_true fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_true fact595) (dec_true fact596) (dec_true fact597) (dec_false fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow436 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact599, realises436⟩
-- 10001000000101100001110: sum(khalimsky-line, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness437 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises437 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  Core.mk_realises 3696657 (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_true fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact619) (dec_true fact620) (dec_true fact621) (dec_false fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow437 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact623, realises437⟩
-- 00000000111101100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness442 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact624, fact625, fact626, fact627, fact629, fact631, fact633, fact634, fact636, fact639, fact641, fact643, fact645, fact647, fact649, fact651, fact653, fact654, fact655, fact657, fact659, fact661, fact663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises442 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  Core.mk_realises 3698432 (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact633) (dec_false fact634) (dec_true fact636) (dec_true fact639) (dec_true fact641) (dec_true fact643) (dec_false fact645) (dec_true fact647) (dec_true fact649) (dec_false fact651) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact657) (dec_true fact659) (dec_true fact661) (dec_false fact663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow442 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact665, realises442⟩
-- 10000001111101100001110: sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness443 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact666, fact667, fact668, fact669, fact628, fact630, fact632, fact671, fact635, fact638, fact640, fact642, fact644, fact646, fact648, fact650, fact652, fact672, fact673, fact656, fact658, fact660, fact662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises443 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  Core.mk_realises 3698561 (dec_true fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact628) (dec_false fact630) (dec_false fact632) (dec_true fact671) (dec_true fact635) (dec_true fact638) (dec_true fact640) (dec_true fact642) (dec_false fact644) (dec_true fact646) (dec_true fact648) (dec_false fact650) (dec_false fact652) (dec_false fact672) (dec_false fact673) (dec_true fact656) (dec_true fact658) (dec_true fact660) (dec_false fact662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow443 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact664, realises443⟩
-- 00001000000111100001110: sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness446 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises446 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  Core.mk_realises 3700752 (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_true fact695) (dec_false fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow446 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact697, realises446⟩
-- 10001000000111100001110: product(cofinite-naturals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness447 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared03.fact778, Shared03.fact782, Shared03.fact769, Shared03.fact784, Shared03.fact760, Shared03.fact785, Shared03.fact777, Shared03.fact737, Shared03.fact775, Shared03.fact744, Shared03.fact750, Shared03.fact758, Shared03.fact753, Shared03.fact770, fact242, Shared03.fact751, Shared03.fact772, Shared03.fact788, Shared03.fact764, Shared03.fact759, Shared03.fact767, Shared03.fact776, Shared03.fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises447 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  Core.mk_realises 3700753 (dec_true Shared03.fact778) (dec_false Shared03.fact782) (dec_false Shared03.fact769) (dec_false Shared03.fact784) (dec_true Shared03.fact760) (dec_false Shared03.fact785) (dec_false Shared03.fact777) (dec_false Shared03.fact737) (dec_false Shared03.fact775) (dec_false Shared03.fact744) (dec_false Shared03.fact750) (dec_true Shared03.fact758) (dec_true Shared03.fact753) (dec_true Shared03.fact770) (dec_true fact242) (dec_false Shared03.fact751) (dec_false Shared03.fact772) (dec_false Shared03.fact788) (dec_false Shared03.fact764) (dec_true Shared03.fact759) (dec_true Shared03.fact767) (dec_true Shared03.fact776) (dec_false Shared03.fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow447 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact780, realises447⟩
-- 00000000011101110001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness474 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact718, fact719, fact720, fact721⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises474 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  Core.mk_realises 3730944 (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_false fact721)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow474 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact722, realises474⟩
-- 10000001011101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness475 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises475 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  Core.mk_realises 3731073 (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact734) (dec_false fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_false fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow475 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact750, realises475⟩
-- 00000000011111111001110: sum(nat-top-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness494 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact769, fact770, fact771, fact772, fact773, fact774, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises494 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  Core.mk_realises 3800576 (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_true fact773) (dec_true fact774) (dec_false fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow494 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact776, realises494⟩
-- 10000001011111111001110: sum(nat-upper-alexandrov, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness495 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact724, fact777, fact778, fact779, fact514, fact516, fact518, fact733, fact521, fact524, fact526, fact528, fact563, fact531, fact534, fact536, fact768, fact780, fact781, fact717, fact542, fact544, fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises495 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  Core.mk_realises 3800705 (dec_true fact724) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact514) (dec_false fact516) (dec_false fact518) (dec_true fact733) (dec_false fact521) (dec_true fact524) (dec_true fact526) (dec_true fact528) (dec_true fact563) (dec_true fact531) (dec_true fact534) (dec_true fact536) (dec_true fact768) (dec_false fact780) (dec_false fact781) (dec_true fact717) (dec_true fact542) (dec_true fact544) (dec_false fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow495 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact548, realises495⟩
-- 00000000111111111001110: sum(nat-top-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness496 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact1149, Shared01.fact1151, Shared01.fact1139, Shared01.fact1152, Shared01.fact1136, Shared01.fact1153, Shared01.fact1148, Shared01.fact1122, Shared01.fact1143, Shared01.fact1124, Shared01.fact1127, Shared01.fact1133, Shared01.fact1131, Shared01.fact1140, Shared01.fact1132, Shared01.fact1130, fact782, Shared01.fact1154, fact783, Shared01.fact1135, Shared01.fact1138, Shared01.fact1145, Shared01.fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises496 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  Core.mk_realises 3800832 (dec_false Shared01.fact1149) (dec_false Shared01.fact1151) (dec_false Shared01.fact1139) (dec_false Shared01.fact1152) (dec_false Shared01.fact1136) (dec_false Shared01.fact1153) (dec_false Shared01.fact1148) (dec_false Shared01.fact1122) (dec_true Shared01.fact1143) (dec_true Shared01.fact1124) (dec_true Shared01.fact1127) (dec_true Shared01.fact1133) (dec_true Shared01.fact1131) (dec_true Shared01.fact1140) (dec_true Shared01.fact1132) (dec_true Shared01.fact1130) (dec_true fact782) (dec_false Shared01.fact1154) (dec_false fact783) (dec_true Shared01.fact1135) (dec_true Shared01.fact1138) (dec_true Shared01.fact1145) (dec_false Shared01.fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow496 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1150, realises496⟩
-- 10000001111111111001110: nat-upper-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness497 : (TopologyByExample.TDSpace TopologyByExample.NatUpperSpace) ∧ (¬(T1Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace)) ∧ (¬(T2Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace) ∧ (CompactSpace TopologyByExample.NatUpperSpace) ∧ (LocallyCompactSpace TopologyByExample.NatUpperSpace) ∧ (PrespectralSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace)) ∧ (¬(Finite TopologyByExample.NatUpperSpace)) ∧ (Countable TopologyByExample.NatUpperSpace) ∧ (FirstCountableTopology TopologyByExample.NatUpperSpace) ∧ (SecondCountableTopology TopologyByExample.NatUpperSpace) ∧ (¬(BaireSpace TopologyByExample.NatUpperSpace)) := ⟨Shared02.fact555, Shared02.fact800, Shared02.fact785, Shared02.fact802, Shared03.fact199, Shared03.fact1066, Shared03.fact1067, Shared03.fact185, Shared03.fact1060, Shared03.fact1195, Shared03.fact1198, Shared03.fact187, Shared03.fact170, Shared03.fact186, Shared03.fact1037, Shared01.fact1129, Shared03.fact169, Shared02.fact806, Shared02.fact780, Shared03.fact195, Shared03.fact1046, Shared03.fact1064, Shared03.fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises497 : Core.studyRow (TopologyByExample.NatUpperSpace) = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  Core.mk_realises 3800961 (dec_true Shared02.fact555) (dec_false Shared02.fact800) (dec_false Shared02.fact785) (dec_false Shared02.fact802) (dec_false Shared03.fact199) (dec_false Shared03.fact1066) (dec_false Shared03.fact1067) (dec_true Shared03.fact185) (dec_true Shared03.fact1060) (dec_true Shared03.fact1195) (dec_true Shared03.fact1198) (dec_true Shared03.fact187) (dec_true Shared03.fact170) (dec_true Shared03.fact186) (dec_true Shared03.fact1037) (dec_true Shared01.fact1129) (dec_true Shared03.fact169) (dec_false Shared02.fact806) (dec_false Shared02.fact780) (dec_true Shared03.fact195) (dec_true Shared03.fact1046) (dec_true Shared03.fact1064) (dec_false Shared03.fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow497 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact244, realises497⟩
-- 00001000000101100000001: sum(product(cofinite-reals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness554 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises554 : Core.studyRow (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  Core.mk_realises 4220944 (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_false fact796) (dec_true fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow554 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact807, realises554⟩
-- 10001000000101100000001: sum(omega-one, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness555 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises555 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  Core.mk_realises 4220945 (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow555 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact831, realises555⟩
-- 11001000000101100000001: sum(omega-one, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness556 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises556 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  Core.mk_realises 4220947 (dec_true fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_true fact845) (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow556 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact855, realises556⟩
-- 10000000000101110000001: closed-extension(sum(omega-one, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness636 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact856, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises636 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  Core.mk_realises 4253697 (dec_true fact856) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_false fact869) (dec_true fact870) (dec_true fact871) (dec_true fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow636 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact880, realises636⟩
-- 00001000000101110000001: sum(omega-one, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness637 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises637 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  Core.mk_realises 4253712 (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_true fact894) (dec_true fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow637 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact904, realises637⟩
-- 10001000000101110000001: sum(omega-one, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness638 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises638 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  Core.mk_realises 4253713 (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_true fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow638 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact928, realises638⟩
-- 11001000000101110000001: sum(omega-one, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness639 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) := ⟨fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises639 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  Core.mk_realises 4253715 (dec_true fact929) (dec_true fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_false fact941) (dec_true fact942) (dec_true fact943) (dec_true fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow639 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)), inferInstance, fact952, realises639⟩
-- 00000000000000010001001: closed-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness703 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises703 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  Core.mk_realises 4751360 (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow703 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact976, realises703⟩
-- 00000000000010010001001: closed-extension(open-extension(sum(johnstone-dcpo, nat-upper-closed-extension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness716 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact977, fact979, fact981, fact985, fact978, fact980, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact1003, fact1004, fact1005, fact1001, fact1006, fact1007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises716 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  Core.mk_realises 4755456 (dec_false fact977) (dec_false fact979) (dec_false fact981) (dec_false fact985) (dec_false fact978) (dec_false fact980) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1001) (dec_false fact1006) (dec_true fact1007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow716 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))), inferInstance, fact1008, realises716⟩
-- 00000000000101100000101: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness780 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1019, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises780 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  Core.mk_realises 5269504 (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1019) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_true fact1024) (dec_true fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_true fact1033)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow780 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1034, realises780⟩
-- 10000000000101100000101: sum(omega-one, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness781 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises781 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  Core.mk_realises 5269505 (dec_true fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_true fact1048) (dec_true fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow781 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1058, realises781⟩
-- 00001000000101100000101: closed-extension(sum(product(omega-one, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness782 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1059, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises782 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  Core.mk_realises 5269520 (dec_false fact1059) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_true fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081) (dec_false fact1082) (dec_true fact1083)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow782 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1084, realises782⟩
-- 10001000000101100000101: closed-extension(sum(omega-one, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness783 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1085, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises783 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  Core.mk_realises 5269521 (dec_true fact1085) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_true fact1099) (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow783 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1109, realises783⟩
-- 00001110000101100000101: sum(omega-one, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness784 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises784 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  Core.mk_realises 5269616 (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_false fact1122) (dec_true fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_true fact1132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow784 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1133, realises784⟩
-- 10001110000101100000101: product(omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness785 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1134, fact1136, fact1137, fact1138, fact1139, fact1141, fact1140, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises785 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5269617 : Nat).testBit i.val) :=
  Core.mk_realises 5269617 (dec_true fact1134) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_true fact1141) (dec_true fact1140) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_false fact1156) (dec_true fact1157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow785 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269617 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1158, realises785⟩
-- 11001110000101100000101: product(omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness786 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1159, fact1160, fact1161, fact1162, Shared02.fact683, fact1164, fact1163, fact1165, fact1166, fact1018, fact1020, Shared02.fact681, Shared02.fact669, Shared02.fact684, Shared02.fact679, Shared02.fact667, Shared02.fact685, fact1167, fact1168, fact220, fact222, fact224, Shared02.fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises786 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  Core.mk_realises 5269619 (dec_true fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true Shared02.fact683) (dec_true fact1164) (dec_true fact1163) (dec_false fact1165) (dec_false fact1166) (dec_false fact1018) (dec_false fact1020) (dec_true Shared02.fact681) (dec_false Shared02.fact669) (dec_true Shared02.fact684) (dec_true Shared02.fact679) (dec_false Shared02.fact667) (dec_false Shared02.fact685) (dec_false fact1167) (dec_false fact1168) (dec_false fact220) (dec_true fact222) (dec_false fact224) (dec_true Shared02.fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow786 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact687, realises786⟩
-- 00000000000101110000101: sum(omega-one, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness849 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises849 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  Core.mk_realises 5302272 (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_true fact1182) (dec_true fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_true fact1191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow849 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1192, realises849⟩
-- 10000000000101110000101: sum(omega-one, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness850 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises850 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  Core.mk_realises 5302273 (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_false fact1205) (dec_true fact1206) (dec_true fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_true fact1215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow850 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1216, realises850⟩
-- 00001000000101110000101: closed-extension(sum(omega-one, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness851 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1217, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises851 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  Core.mk_realises 5302288 (dec_false fact1217) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_false fact1230) (dec_true fact1231) (dec_true fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_true fact1240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow851 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1241, realises851⟩
-- 10001000000101110000101: closed-extension(sum(omega-one, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness852 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1242, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises852 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  Core.mk_realises 5302289 (dec_true fact1242) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_true fact1256) (dec_true fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263) (dec_false fact1264) (dec_true fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow852 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1266, realises852⟩
-- 00001110000101110000101: sum(omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness853 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises853 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  Core.mk_realises 5302384 (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_false fact1288) (dec_true fact1289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow853 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1290, realises853⟩
-- 10000000000111110000101: open-extension(sum(omega-one, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness864 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1291, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises864 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  Core.mk_realises 5306369 (dec_true fact1291) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_false fact1313) (dec_true fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow864 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1315, realises864⟩
-- 10001110000111110000101: open-extension(omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness868 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) := ⟨fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises868 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)) = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  Core.mk_realises 5306481 (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_true fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_false fact1337) (dec_true fact1338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow868 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)), inferInstance, fact1339, realises868⟩
-- 11111110000101110100101: omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness885 : (TopologyByExample.TDSpace TopologyByExample.OmegaOne) ∧ (T1Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.OmegaOne) ∧ (T2Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOne) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne) ∧ (¬(CompactSpace TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace TopologyByExample.OmegaOne) ∧ (PrespectralSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOne) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace TopologyByExample.OmegaOne) ∧ (¬(Finite TopologyByExample.OmegaOne)) ∧ (¬(Countable TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology TopologyByExample.OmegaOne) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOne)) ∧ (BaireSpace TopologyByExample.OmegaOne) := ⟨Shared00.fact318, Shared02.fact672, Shared00.fact323, Shared02.fact671, Shared02.fact682, Shared00.fact344, Shared00.fact342, Shared00.fact317, Shared00.fact340, Shared00.fact320, Shared00.fact319, Shared02.fact680, Shared02.fact668, Shared02.fact677, Shared02.fact678, Shared00.fact324, Shared00.fact339, Shared02.fact675, Shared00.fact337, Shared00.fact335, Shared00.fact338, Shared00.fact341, Shared02.fact664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises885 : Core.studyRow (TopologyByExample.OmegaOne) = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  Core.mk_realises 5433471 (dec_true Shared00.fact318) (dec_true Shared02.fact672) (dec_true Shared00.fact323) (dec_true Shared02.fact671) (dec_true Shared02.fact682) (dec_true Shared00.fact344) (dec_true Shared00.fact342) (dec_false Shared00.fact317) (dec_false Shared00.fact340) (dec_false Shared00.fact320) (dec_false Shared00.fact319) (dec_true Shared02.fact680) (dec_false Shared02.fact668) (dec_true Shared02.fact677) (dec_true Shared02.fact678) (dec_true Shared00.fact324) (dec_false Shared00.fact339) (dec_true Shared02.fact675) (dec_false Shared00.fact337) (dec_false Shared00.fact335) (dec_true Shared00.fact338) (dec_false Shared00.fact341) (dec_true Shared02.fact664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow885 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOne), inferInstance, Shared02.fact686, realises885⟩
-- 00000000001101010000111: closed-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness975 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises975 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  Core.mk_realises 7384064 (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_true fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1354) (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow975 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1363, realises975⟩
-- 00000000001111010000111: sum(unit-interval-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness987 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises987 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  Core.mk_realises 7388160 (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376) (dec_true fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow987 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1388, realises987⟩
-- 00000000011101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness998 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1390, fact1391, fact1392, fact1393, fact1395, fact1397, fact1399, fact1401, fact1403, fact1405, fact1407, fact1409, fact1410, fact1412, fact1414, fact1416, fact1417, fact1418, fact1419, fact1421, fact1423, fact1425, fact1427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises998 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  Core.mk_realises 7400960 (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1395) (dec_false fact1397) (dec_false fact1399) (dec_false fact1401) (dec_false fact1403) (dec_true fact1405) (dec_true fact1407) (dec_true fact1409) (dec_false fact1410) (dec_true fact1412) (dec_true fact1414) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1421) (dec_true fact1423) (dec_true fact1425) (dec_true fact1427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow998 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1429, realises998⟩
-- 00000000011111110000111: sum(power-nat-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1009 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1389, fact1430, fact1431, fact1432, fact1394, fact1396, fact1398, fact1400, fact1402, fact1404, fact1406, fact1408, fact1433, fact1411, fact1413, fact1415, fact1434, fact1435, fact1436, fact1420, fact1422, fact1424, fact1426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1009 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  Core.mk_realises 7405056 (dec_false fact1389) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1394) (dec_false fact1396) (dec_false fact1398) (dec_false fact1400) (dec_false fact1402) (dec_true fact1404) (dec_true fact1406) (dec_true fact1408) (dec_true fact1433) (dec_true fact1411) (dec_true fact1413) (dec_true fact1415) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1420) (dec_true fact1422) (dec_true fact1424) (dec_true fact1426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1009 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1428, realises1009⟩
-- 00001000000101100001111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1030 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1437, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1030 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  Core.mk_realises 7890960 (dec_false fact1437) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1030 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1464, realises1030⟩
-- 00000000111101100001111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1039 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1475, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1039 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  Core.mk_realises 7892736 (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1475) (dec_true fact1477) (dec_true fact1478) (dec_false fact1479) (dec_true fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1039 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1490, realises1039⟩
-- 00001110111101100001111: sum(nat-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1040 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1040 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  Core.mk_realises 7892848 (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_true fact1496) (dec_true fact1497) (dec_false fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501) (dec_true fact1502) (dec_false fact1503) (dec_true fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1040 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1514, realises1040⟩
-- 10000001111101100001111: sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1041 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1515, Shared03.fact1174, Shared03.fact1154, Shared03.fact1176, Shared03.fact1147, Shared03.fact1177, Shared03.fact1170, fact1516, Shared03.fact1163, fact1474, fact1476, Shared03.fact1142, Shared03.fact1133, Shared03.fact1156, Shared03.fact1137, Shared03.fact1131, Shared03.fact1158, Shared03.fact1180, Shared03.fact1149, Shared03.fact1145, Shared03.fact1152, Shared03.fact1166, Shared03.fact1129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1041 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  Core.mk_realises 7892865 (dec_true fact1515) (dec_false Shared03.fact1174) (dec_false Shared03.fact1154) (dec_false Shared03.fact1176) (dec_false Shared03.fact1147) (dec_false Shared03.fact1177) (dec_false Shared03.fact1170) (dec_true fact1516) (dec_true Shared03.fact1163) (dec_true fact1474) (dec_true fact1476) (dec_true Shared03.fact1142) (dec_false Shared03.fact1133) (dec_true Shared03.fact1156) (dec_true Shared03.fact1137) (dec_false Shared03.fact1131) (dec_false Shared03.fact1158) (dec_false Shared03.fact1180) (dec_false Shared03.fact1149) (dec_true Shared03.fact1145) (dec_true Shared03.fact1152) (dec_true Shared03.fact1166) (dec_true Shared03.fact1129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1041 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared03.fact1172, realises1041⟩
-- 10001111111101100001111: product(khalimsky-line, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1042 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared00.fact708, Shared00.fact713, Shared00.fact700, Shared00.fact718, Shared03.fact1161, Shared00.fact719, Shared00.fact706, fact670, Shared03.fact1162, fact637, Shared03.fact1160, Shared03.fact1141, Shared03.fact1132, Shared03.fact1155, Shared03.fact1136, Shared03.fact1130, Shared03.fact1157, Shared00.fact720, Shared00.fact692, Shared03.fact1144, Shared03.fact1151, Shared03.fact1165, Shared03.fact1128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1042 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  Core.mk_realises 7892977 (dec_true Shared00.fact708) (dec_false Shared00.fact713) (dec_false Shared00.fact700) (dec_false Shared00.fact718) (dec_true Shared03.fact1161) (dec_true Shared00.fact719) (dec_true Shared00.fact706) (dec_true fact670) (dec_true Shared03.fact1162) (dec_true fact637) (dec_true Shared03.fact1160) (dec_true Shared03.fact1141) (dec_false Shared03.fact1132) (dec_true Shared03.fact1155) (dec_true Shared03.fact1136) (dec_false Shared03.fact1130) (dec_false Shared03.fact1157) (dec_false Shared00.fact720) (dec_false Shared00.fact692) (dec_true Shared03.fact1144) (dec_true Shared03.fact1151) (dec_true Shared03.fact1165) (dec_true Shared03.fact1128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1042 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact1171, realises1042⟩
-- 00001000000111100001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1045 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1517, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1045 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  Core.mk_realises 7895056 (dec_false fact1517) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1045 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1541, realises1045⟩
-- 00000000111111100001111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1054 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared03.fact1189, Shared03.fact1191, Shared03.fact1186, Shared03.fact1192, Shared03.fact1184, Shared03.fact1193, Shared03.fact1188, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, Shared03.fact1182, fact1550, Shared03.fact1194, fact1551, Shared03.fact1183, Shared03.fact1185, Shared03.fact1187, Shared03.fact1181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1054 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  Core.mk_realises 7896832 (dec_false Shared03.fact1189) (dec_false Shared03.fact1191) (dec_false Shared03.fact1186) (dec_false Shared03.fact1192) (dec_false Shared03.fact1184) (dec_false Shared03.fact1193) (dec_false Shared03.fact1188) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548) (dec_true fact1549) (dec_false Shared03.fact1182) (dec_false fact1550) (dec_false Shared03.fact1194) (dec_false fact1551) (dec_true Shared03.fact1183) (dec_true Shared03.fact1185) (dec_true Shared03.fact1187) (dec_true Shared03.fact1181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1054 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared03.fact1190, realises1054⟩
-- 00000000011101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1079 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1552, fact1553, fact1554, fact1555, fact1557, fact1559, fact1561, fact1562, fact1564, fact1566, fact1568, fact1570, fact1572, fact1574, fact1576, fact1578, fact1580, fact1581, fact1582, fact1584, fact1586, fact1588, fact1590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1079 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  Core.mk_realises 7925248 (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1557) (dec_false fact1559) (dec_false fact1561) (dec_false fact1562) (dec_false fact1564) (dec_true fact1566) (dec_true fact1568) (dec_true fact1570) (dec_false fact1572) (dec_true fact1574) (dec_true fact1576) (dec_true fact1578) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1584) (dec_true fact1586) (dec_true fact1588) (dec_true fact1590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1079 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1592, realises1079⟩
-- 10000001011101110001111: sum(khalimsky-line, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1080 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1593, fact1594, fact1595, fact1596, fact1556, fact1558, fact1560, fact1597, fact1563, fact1565, fact1567, fact1569, fact1571, fact1573, fact1575, fact1577, fact1579, fact1598, fact1599, fact1583, fact1585, fact1587, fact1589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1080 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  Core.mk_realises 7925377 (dec_true fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1556) (dec_false fact1558) (dec_false fact1560) (dec_true fact1597) (dec_false fact1563) (dec_true fact1565) (dec_true fact1567) (dec_true fact1569) (dec_false fact1571) (dec_true fact1573) (dec_true fact1575) (dec_true fact1577) (dec_false fact1579) (dec_false fact1598) (dec_false fact1599) (dec_true fact1583) (dec_true fact1585) (dec_true fact1587) (dec_true fact1589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1080 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1591, realises1080⟩
-- 00000000011111111001111: sum(nat-top-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1106 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  Core.mk_realises 7994880 (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1623, realises1106⟩
-- 10000001011111111001111: nat-upper-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1107 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (Countable (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) := ⟨fact723, fact449, fact451, fact453, fact124, fact456, fact458, fact732, fact129, fact523, fact463, fact465, fact562, fact468, fact533, fact137, fact767, fact473, fact475, fact142, fact478, fact480, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1107 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  Core.mk_realises 7995009 (dec_true fact723) (dec_false fact449) (dec_false fact451) (dec_false fact453) (dec_false fact124) (dec_false fact456) (dec_false fact458) (dec_true fact732) (dec_false fact129) (dec_true fact523) (dec_true fact463) (dec_true fact465) (dec_true fact562) (dec_true fact468) (dec_true fact533) (dec_true fact137) (dec_true fact767) (dec_false fact473) (dec_false fact475) (dec_true fact142) (dec_true fact478) (dec_true fact480) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace), inferInstance, fact147, realises1107⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
