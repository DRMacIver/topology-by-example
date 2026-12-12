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
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp7 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp8 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp9 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp10 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp11 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp18 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp21 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp27 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp29 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp33 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp35 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp36 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp37 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp38 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp40 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp41 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp42 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp43 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp44 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp46 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp47 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp48 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp49 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp52 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp54 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp55 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp58 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp59 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp60 := (TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp61 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp62 := (TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp63 := (TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := (CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp65 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp67 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)
private noncomputable abbrev sp69 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact712 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp9)) :=
  propLogic18 _ _ _ Shared02.fact714 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact705 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp9)) :=
  propLogic18 _ _ _ Shared02.fact715 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact702 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact716 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact711 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic18 _ _ _ Shared02.fact691 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact708 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact694 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic24 _ _ _ Shared01.fact762 Shared02.fact699 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp9)) :=
  propLogic23 _ _ _ Shared01.fact750 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : LocallyCompactSpace (sp9) :=
  propLogic24 _ _ _ Shared01.fact763 Shared02.fact706 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : PrespectralSpace (sp9) :=
  propLogic24 _ _ _ Shared01.fact760 Shared02.fact698 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic23 _ _ _ Shared01.fact748 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic23 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact717 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp9)) :=
  propLogic18 _ _ _ Shared02.fact703 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp9)) :=
  propLogic18 _ _ _ Shared02.fact701 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp9)) :=
  propLogic18 _ _ _ Shared02.fact704 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp9)) :=
  propLogic18 _ _ _ Shared02.fact710 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp9)) :=
  propLogic18 _ _ _ Shared02.fact693 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp9) :=
  propLogic24 _ _ _ Shared01.fact766 Shared02.fact713 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact646 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact25 : ¬(T1Space (sp23)) :=
  propLogic17 _ _ _ Shared01.fact649 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact639 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact27 : ¬(T2Space (sp23)) :=
  propLogic17 _ _ _ Shared01.fact650 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact28 : TopologyByExample.DSpace (sp63) :=
  propLogic10 _ _ _ Shared02.fact388 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact29 : TopologyByExample.DSpace (sp23) :=
  propLogic62 _ _ _ Shared01.fact635 fact28 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact651 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact31 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact644 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact32 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic17 _ _ _ Shared01.fact615 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact33 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact641 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact34 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact616 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact35 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact618 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact36 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic62 _ _ _ Shared01.fact628 Shared01.fact762 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact37 : ¬(CompactSpace (sp23)) :=
  propLogic25 _ _ _ Shared01.fact750 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact38 : LocallyCompactSpace (sp23) :=
  propLogic62 _ _ _ Shared01.fact640 Shared01.fact763 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact39 : PrespectralSpace (sp23) :=
  propLogic62 _ _ _ Shared01.fact625 Shared01.fact760 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact40 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic25 _ _ _ Shared01.fact748 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic25 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact652 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact43 : ¬(Finite (sp23)) :=
  propLogic17 _ _ _ Shared01.fact636 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact44 : ¬(Countable (sp23)) :=
  propLogic17 _ _ _ Shared01.fact630 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact45 : ¬(FirstCountableTopology (sp23)) :=
  propLogic17 _ _ _ Shared01.fact638 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact46 : ¬(SecondCountableTopology (sp23)) :=
  propLogic17 _ _ _ Shared01.fact643 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact47 : ¬(BaireSpace (sp23)) :=
  propLogic17 _ _ _ Shared01.fact617 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact48 : T0Space (sp23) :=
  propLogic62 _ _ _ Shared01.fact647 Shared01.fact766 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact49 : TopologyByExample.TDSpace (sp33) :=
  propLogic24 _ _ _ Shared02.fact370 Shared00.fact754 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact50 : ¬(T1Space (sp33)) :=
  propLogic18 _ _ _ Shared00.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact51 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic18 _ _ _ Shared00.fact747 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : ¬(T2Space (sp33)) :=
  propLogic18 _ _ _ Shared00.fact763 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : TopologyByExample.DSpace (sp33) :=
  propLogic24 _ _ _ Shared02.fact388 Shared00.fact743 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ _ Shared00.fact764 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ _ Shared00.fact752 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic23 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic23 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic23 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic23 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared02.fact384 Shared00.fact740 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : ¬(CompactSpace (sp33)) :=
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact62 : LocallyCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared02.fact382 Shared00.fact748 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact63 : PrespectralSpace (sp33) :=
  propLogic24 _ _ _ Shared02.fact383 Shared00.fact739 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact64 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic18 _ _ _ Shared00.fact736 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact65 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic23 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic18 _ _ _ Shared00.fact767 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact67 : ¬(Finite (sp33)) :=
  propLogic23 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact68 : ¬(Countable (sp33)) :=
  propLogic23 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact69 : ¬(FirstCountableTopology (sp33)) :=
  propLogic18 _ _ _ Shared00.fact745 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact70 : ¬(SecondCountableTopology (sp33)) :=
  propLogic23 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact71 : ¬(BaireSpace (sp33)) :=
  propLogic18 _ _ _ Shared00.fact734 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact72 : T0Space (sp33) :=
  propLogic24 _ _ _ Shared02.fact395 Shared00.fact755 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact73 : TopologyByExample.TDSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact370 Shared01.fact474 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact74 : T1Space (sp29) :=
  propLogic72 _ _ _ Shared02.fact365 Shared01.fact477 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact75 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact468 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact76 : ¬(T2Space (sp29)) :=
  propLogic71 _ _ _ Shared01.fact480 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact77 : TopologyByExample.DSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact388 Shared01.fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact78 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact481 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact79 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact471 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact384 Shared01.fact460 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(CompactSpace (sp29)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : LocallyCompactSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact382 Shared01.fact469 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact87 : PrespectralSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact383 Shared01.fact457 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact88 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact455 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact89 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact484 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact91 : ¬(Finite (sp29)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact92 : ¬(Countable (sp29)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : ¬(FirstCountableTopology (sp29)) :=
  propLogic71 _ _ _ Shared01.fact465 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact94 : ¬(SecondCountableTopology (sp29)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact95 : ¬(BaireSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact453 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact96 : T0Space (sp29) :=
  propLogic72 _ _ _ Shared02.fact395 Shared01.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact97 : TopologyByExample.TDSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact370 Shared03.fact687 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact98 : ¬(T1Space (sp54)) :=
  propLogic71 _ _ _ Shared03.fact690 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic71 _ _ _ Shared03.fact681 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact100 : ¬(T2Space (sp54)) :=
  propLogic71 _ _ _ Shared03.fact692 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact101 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic71 _ _ _ Shared03.fact677 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact102 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic71 _ _ _ Shared03.fact693 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact103 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic71 _ _ _ Shared03.fact685 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact384 Shared03.fact675 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(CompactSpace (sp54)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : LocallyCompactSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact382 Shared03.fact682 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : PrespectralSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact383 Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact376 Shared03.fact669 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic71 _ _ _ Shared03.fact696 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(Finite (sp54)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(Countable (sp54)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(FirstCountableTopology (sp54)) :=
  propLogic71 _ _ _ Shared03.fact679 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(SecondCountableTopology (sp54)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(BaireSpace (sp54)) :=
  propLogic71 _ _ _ Shared03.fact665 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared02.fact395 Shared03.fact688 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : TopologyByExample.TDSpace (sp35) :=
  propLogic62 _ _ _ Shared02.fact370 Shared00.fact320 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact122 : ¬(T1Space (sp35)) :=
  propLogic25 _ _ _ Shared00.fact322 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact123 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic25 _ _ _ Shared00.fact314 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact124 : ¬(T2Space (sp35)) :=
  propLogic25 _ _ _ Shared00.fact323 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact125 : TopologyByExample.DSpace (sp35) :=
  propLogic62 _ _ _ Shared02.fact388 Shared00.fact311 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact126 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic25 _ _ _ Shared00.fact324 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact127 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic25 _ _ _ Shared00.fact318 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact128 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic17 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact129 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic17 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact130 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic17 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact131 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic17 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact132 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic62 _ _ _ Shared02.fact384 Shared00.fact308 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact133 : ¬(CompactSpace (sp35)) :=
  propLogic17 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact134 : LocallyCompactSpace (sp35) :=
  propLogic62 _ _ _ Shared02.fact382 Shared00.fact315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact135 : PrespectralSpace (sp35) :=
  propLogic62 _ _ _ Shared02.fact383 Shared00.fact307 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact136 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic62 _ _ _ Shared02.fact376 Shared00.fact306 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic17 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic25 _ _ _ Shared00.fact325 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(Finite (sp35)) :=
  propLogic17 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact140 : ¬(Countable (sp35)) :=
  propLogic17 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(FirstCountableTopology (sp35)) :=
  propLogic25 _ _ _ Shared00.fact313 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact142 : ¬(SecondCountableTopology (sp35)) :=
  propLogic17 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : ¬(BaireSpace (sp35)) :=
  propLogic25 _ _ _ Shared00.fact303 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact144 : T0Space (sp35) :=
  propLogic62 _ _ _ Shared02.fact395 Shared00.fact321 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact145 : TopologyByExample.TDSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact370 Shared03.fact21 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : T1Space (sp61) :=
  propLogic24 _ _ _ Shared02.fact365 Shared03.fact12 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(T2Space (sp61)) :=
  propLogic18 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : TopologyByExample.DSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact388 Shared03.fact13 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic18 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact384 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(CompactSpace (sp61)) :=
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : LocallyCompactSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact382 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : PrespectralSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact383 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact376 Shared03.fact6 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic23 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(Finite (sp61)) :=
  propLogic18 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact164 : ¬(Countable (sp61)) :=
  propLogic23 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(FirstCountableTopology (sp61)) :=
  propLogic18 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact166 : ¬(SecondCountableTopology (sp61)) :=
  propLogic18 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : ¬(BaireSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact168 : T0Space (sp61) :=
  propLogic24 _ _ _ Shared02.fact395 Shared03.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact170 : ¬(T1Space (sp39)) :=
  propLogic23 _ _ _ Shared02.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact171 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact251 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact172 : ¬(T2Space (sp39)) :=
  propLogic23 _ _ _ Shared02.fact253 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact173 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic18 _ _ _ Shared02.fact348 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact174 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact175 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact176 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic23 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact177 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic18 _ _ _ Shared02.fact354 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact178 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact179 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact180 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact181 : ¬(CompactSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact182 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact183 : ¬(PrespectralSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact184 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic24 _ _ _ Shared02.fact10 Shared02.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact185 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact255 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact187 : ¬(Finite (sp39)) :=
  propLogic23 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact188 : Countable (sp39) :=
  propLogic24 _ _ _ Shared02.fact3 Shared02.fact347 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact189 : ¬(FirstCountableTopology (sp39)) :=
  propLogic23 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact190 : ¬(SecondCountableTopology (sp39)) :=
  propLogic23 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact191 : ¬(BaireSpace (sp39)) :=
  propLogic23 _ _ _ Shared02.fact250 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact192 : T0Space (sp39) :=
  propLogic24 _ _ _ Shared02.fact36 Shared02.fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact193 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic20 _ _ fact169 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition194 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h391 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition195 : Nonempty (sp39) := by
  have h392 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition194
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h392
  have h390 : Nonempty (sp39) := inferInstance
  exact h390
private theorem fact196 : ¬(T1Space (sp17)) :=
  have _h393 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact197 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h396 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact198 : ¬(T2Space (sp17)) :=
  have _h399 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact199 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic20 _ _ fact173 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact200 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic20 _ _ fact174 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact201 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic20 _ _ fact175 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact202 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic20 _ _ fact176 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact203 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic20 _ _ fact177 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact204 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic20 _ _ fact178 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact205 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic20 _ _ fact179 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact206 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic20 _ _ fact180 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact207 : CompactSpace (sp17) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact208 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic20 _ _ fact182 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact209 : ¬(PrespectralSpace (sp17)) :=
  propLogic20 _ _ fact183 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact210 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic6 _ _ fact184 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic20 _ _ fact185 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact212 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h428 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact213 : ¬(Finite (sp17)) :=
  propLogic20 _ _ fact187 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact214 : Countable (sp17) :=
  propLogic6 _ _ fact188 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact215 : ¬(FirstCountableTopology (sp17)) :=
  propLogic20 _ _ fact189 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact216 : ¬(SecondCountableTopology (sp17)) :=
  propLogic20 _ _ fact190 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact217 : ¬(BaireSpace (sp17)) :=
  propLogic20 _ _ fact191 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact218 : T0Space (sp17) :=
  propLogic6 _ _ fact192 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact219 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1099 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact220 : ¬(T1Space (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1101 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact221 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1094 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact222 : ¬(T2Space (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1103 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact223 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1090 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact224 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1104 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact225 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1098 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact226 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact227 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact228 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact229 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact230 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic72 _ _ _ Shared02.fact384 Shared03.fact1088 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact231 : ¬(CompactSpace (sp16)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact232 : LocallyCompactSpace (sp16) :=
  propLogic72 _ _ _ Shared02.fact382 Shared03.fact1095 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact233 : PrespectralSpace (sp16) :=
  propLogic72 _ _ _ Shared02.fact383 Shared03.fact1087 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact234 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1085 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact235 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1107 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact237 : ¬(Finite (sp16)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact238 : ¬(Countable (sp16)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact239 : FirstCountableTopology (sp16) :=
  propLogic72 _ _ _ Shared02.fact390 Shared03.fact1091 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact240 : ¬(SecondCountableTopology (sp16)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact241 : ¬(BaireSpace (sp16)) :=
  propLogic71 _ _ _ Shared03.fact1083 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact242 : T0Space (sp16) :=
  propLogic72 _ _ _ Shared02.fact395 Shared03.fact1100 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact243 : TopologyByExample.TDSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact370 Shared01.fact532 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact244 : ¬(T1Space (sp38)) :=
  propLogic71 _ _ _ Shared01.fact535 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic71 _ _ _ Shared01.fact518 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : ¬(T2Space (sp38)) :=
  propLogic71 _ _ _ Shared01.fact537 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic71 _ _ _ Shared01.fact510 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic71 _ _ _ Shared01.fact538 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic71 _ _ _ Shared01.fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact384 Shared01.fact506 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(CompactSpace (sp38)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : LocallyCompactSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact382 Shared01.fact519 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : PrespectralSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact383 Shared01.fact502 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic71 _ _ _ Shared01.fact496 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic71 _ _ _ Shared01.fact539 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : ¬(Finite (sp38)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact262 : ¬(Countable (sp38)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact263 : FirstCountableTopology (sp38) :=
  propLogic72 _ _ _ Shared02.fact390 Shared01.fact516 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : ¬(SecondCountableTopology (sp38)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact265 : ¬(BaireSpace (sp38)) :=
  propLogic71 _ _ _ Shared01.fact494 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact266 : T0Space (sp38) :=
  propLogic72 _ _ _ Shared02.fact395 Shared01.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact267 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic18 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(T1Space (sp21)) :=
  propLogic18 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic18 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(T2Space (sp21)) :=
  propLogic18 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : TopologyByExample.DSpace (sp21) :=
  propLogic24 _ _ _ fact28 Shared02.fact1098 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic18 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic18 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic18 _ _ _ Shared02.fact1050 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic18 _ _ _ Shared02.fact1116 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic18 _ _ _ Shared02.fact1052 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic18 _ _ _ Shared02.fact1054 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic24 _ _ _ Shared01.fact762 Shared02.fact1088 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : ¬(CompactSpace (sp21)) :=
  propLogic23 _ _ _ Shared01.fact750 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact280 : LocallyCompactSpace (sp21) :=
  propLogic24 _ _ _ Shared01.fact763 Shared02.fact1109 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact281 : PrespectralSpace (sp21) :=
  propLogic24 _ _ _ Shared01.fact760 Shared02.fact1083 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact282 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic23 _ _ _ Shared01.fact748 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact283 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic23 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact284 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic18 _ _ _ Shared00.fact623 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact285 : ¬(Finite (sp21)) :=
  propLogic18 _ _ _ Shared02.fact1100 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition286 : Nonempty TopologyByExample.OmegaOne := by
  have h578 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition287 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h580 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h580
private theorem fact288 : ¬(Countable (sp63)) :=
  have _h579 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h581 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic18 _ _ _ Shared03.fact362 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact289 : ¬(Countable (sp21)) :=
  propLogic23 _ _ _ fact288 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact290 : FirstCountableTopology (sp63) :=
  propLogic10 _ _ _ Shared02.fact390 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact291 : FirstCountableTopology (sp21) :=
  propLogic24 _ _ _ fact290 Shared02.fact1106 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact292 : ¬(SecondCountableTopology (sp63)) :=
  have _h590 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic26 _ _ Shared02.fact393 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact293 : ¬(SecondCountableTopology (sp21)) :=
  propLogic23 _ _ _ fact292 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact294 : ¬(BaireSpace (sp21)) :=
  propLogic18 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact295 : T0Space (sp21) :=
  propLogic24 _ _ _ Shared01.fact766 Shared02.fact1128 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact296 : TopologyByExample.TDSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact370 Shared03.fact652 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact297 : ¬(T1Space (sp48)) :=
  propLogic71 _ _ _ Shared03.fact655 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact644 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact299 : ¬(T2Space (sp48)) :=
  propLogic71 _ _ _ Shared03.fact657 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact300 : TopologyByExample.DSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact388 Shared03.fact637 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact301 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact302 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact651 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact303 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact304 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact306 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact307 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact384 Shared03.fact635 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact308 : ¬(CompactSpace (sp48)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact309 : LocallyCompactSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact382 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact310 : PrespectralSpace (sp64) :=
  propLogic9 _ _ _ Shared03.fact611 Shared03.fact542 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact311 : PrespectralSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact383 fact310 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact312 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact633 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact313 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact314 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact661 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact315 : ¬(Finite (sp48)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact316 : ¬(Countable (sp48)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact317 : FirstCountableTopology (sp48) :=
  propLogic72 _ _ _ Shared02.fact390 Shared03.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact318 : ¬(SecondCountableTopology (sp48)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact319 : ¬(BaireSpace (sp48)) :=
  propLogic71 _ _ _ Shared03.fact631 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact320 : T0Space (sp48) :=
  propLogic72 _ _ _ Shared02.fact395 Shared03.fact653 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (sp64)))
private theorem fact321 : TopologyByExample.TDSpace (sp51) :=
  propLogic72 _ _ _ Shared02.fact370 Shared03.fact394 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact322 : T1Space (sp51) :=
  propLogic72 _ _ _ Shared02.fact365 Shared03.fact619 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact323 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic71 _ _ _ Shared03.fact617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact324 : ¬(T2Space (sp51)) :=
  propLogic71 _ _ _ Shared03.fact621 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact325 : TopologyByExample.DSpace (sp51) :=
  propLogic72 _ _ _ Shared02.fact388 Shared03.fact367 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact326 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic71 _ _ _ Shared03.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact327 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic71 _ _ _ Shared03.fact390 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact328 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact329 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact330 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact331 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact332 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic72 _ _ _ Shared02.fact384 Shared03.fact615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact333 : ¬(CompactSpace (sp51)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact334 : LocallyCompactSpace (sp51) :=
  propLogic72 _ _ _ Shared02.fact382 Shared03.fact618 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : PrespectralSpace (sp51) :=
  propLogic72 _ _ _ Shared02.fact383 Shared03.fact612 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic71 _ _ _ Shared03.fact360 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic71 _ _ _ Shared03.fact622 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : ¬(Finite (sp51)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : ¬(Countable (sp51)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : FirstCountableTopology (sp51) :=
  propLogic72 _ _ _ Shared02.fact390 Shared03.fact376 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact342 : ¬(SecondCountableTopology (sp51)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact343 : ¬(BaireSpace (sp51)) :=
  propLogic71 _ _ _ Shared03.fact355 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact344 : T0Space (sp51) :=
  propLogic72 _ _ _ Shared02.fact395 Shared03.fact398 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact345 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic20 _ _ fact219 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition346 : Nonempty (sp16) := by
  have h699 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h699
  have h698 : Nonempty (sp16) := inferInstance
  exact h698
private theorem fact347 : ¬(T1Space (sp4)) :=
  have _h700 : Nonempty (sp16) := condition346
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact348 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h703 : Nonempty (sp16) := condition346
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact349 : ¬(T2Space (sp4)) :=
  have _h706 : Nonempty (sp16) := condition346
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact350 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic20 _ _ fact223 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact351 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic20 _ _ fact224 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact352 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic20 _ _ fact225 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact353 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic20 _ _ fact226 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact354 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic20 _ _ fact227 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact355 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic20 _ _ fact228 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact356 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic20 _ _ fact229 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact357 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic6 _ _ fact230 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact358 : CompactSpace (sp4) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact359 : LocallyCompactSpace (sp4) :=
  propLogic6 _ _ fact232 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact360 : PrespectralSpace (sp4) :=
  propLogic6 _ _ fact233 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact361 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic20 _ _ fact234 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact362 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic20 _ _ fact235 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact363 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h735 : Nonempty (sp16) := condition346
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact364 : ¬(Finite (sp4)) :=
  propLogic20 _ _ fact237 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact365 : ¬(Countable (sp4)) :=
  propLogic20 _ _ fact238 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact366 : FirstCountableTopology (sp4) :=
  propLogic6 _ _ fact239 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact367 : ¬(SecondCountableTopology (sp4)) :=
  propLogic20 _ _ fact240 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact368 : ¬(BaireSpace (sp4)) :=
  propLogic20 _ _ fact241 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact369 : T0Space (sp4) :=
  propLogic6 _ _ fact242 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact370 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic71 _ _ _ Shared02.fact929 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(T1Space (sp43)) :=
  propLogic71 _ _ _ Shared02.fact932 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact372 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic71 _ _ _ Shared02.fact923 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(T2Space (sp43)) :=
  propLogic71 _ _ _ Shared02.fact934 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic71 _ _ _ Shared02.fact920 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic71 _ _ _ Shared02.fact935 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic71 _ _ _ Shared02.fact928 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact378 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact380 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact381 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic72 _ _ _ Shared02.fact384 Shared02.fact918 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(CompactSpace (sp43)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact383 : LocallyCompactSpace (sp43) :=
  propLogic72 _ _ _ Shared02.fact382 Shared02.fact924 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact384 : PrespectralSpace (sp43) :=
  propLogic72 _ _ _ Shared02.fact383 Shared02.fact917 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact385 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic72 _ _ _ Shared02.fact376 Shared02.fact914 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic71 _ _ _ Shared02.fact938 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(Finite (sp43)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(Countable (sp43)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact390 : FirstCountableTopology (sp43) :=
  propLogic72 _ _ _ Shared02.fact390 Shared02.fact921 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact391 : ¬(SecondCountableTopology (sp43)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(BaireSpace (sp43)) :=
  propLogic71 _ _ _ Shared02.fact912 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact393 : T0Space (sp43) :=
  propLogic72 _ _ _ Shared02.fact395 Shared02.fact930 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact394 : TopologyByExample.TDSpace (sp66) :=
  propLogic24 _ _ _ Shared02.fact370 Shared03.fact686 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact395 : ¬(T1Space (sp66)) :=
  propLogic18 _ _ _ Shared03.fact689 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact396 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic18 _ _ _ Shared03.fact1093 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact397 : ¬(T2Space (sp66)) :=
  propLogic18 _ _ _ Shared03.fact1102 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact398 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic18 _ _ _ Shared03.fact155 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic18 _ _ _ Shared03.fact941 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic18 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic23 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic23 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic23 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact404 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic23 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact405 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic24 _ _ _ Shared02.fact384 Shared03.fact141 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact406 : ¬(CompactSpace (sp66)) :=
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact407 : LocallyCompactSpace (sp66) :=
  propLogic24 _ _ _ Shared02.fact382 Shared03.fact140 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact408 : PrespectralSpace (sp66) :=
  propLogic24 _ _ _ Shared02.fact383 Shared03.fact673 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact409 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic24 _ _ _ Shared02.fact376 Shared02.fact324 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic23 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic18 _ _ _ Shared03.fact1106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact412 : ¬(Finite (sp66)) :=
  propLogic18 _ _ _ Shared03.fact1092 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact413 : ¬(Countable (sp66)) :=
  propLogic23 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact414 : FirstCountableTopology (sp66) :=
  propLogic24 _ _ _ Shared02.fact390 Shared03.fact932 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact415 : ¬(SecondCountableTopology (sp66)) :=
  propLogic23 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact416 : ¬(BaireSpace (sp66)) :=
  propLogic18 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact417 : T0Space (sp66) :=
  propLogic24 _ _ _ Shared02.fact395 Shared03.fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact418 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic71 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : ¬(T1Space (sp53)) :=
  propLogic71 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic71 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact421 : ¬(T2Space (sp53)) :=
  propLogic71 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : TopologyByExample.DSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact388 Shared02.fact1098 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact423 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic71 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic71 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact426 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact428 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact384 Shared02.fact1088 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(CompactSpace (sp53)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : LocallyCompactSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact382 Shared02.fact1109 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : PrespectralSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact383 Shared02.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact376 Shared02.fact1064 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic71 _ _ _ Shared00.fact623 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : ¬(Finite (sp53)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : ¬(Countable (sp53)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact438 : FirstCountableTopology (sp53) :=
  propLogic72 _ _ _ Shared02.fact390 Shared02.fact1106 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : ¬(SecondCountableTopology (sp53)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact440 : ¬(BaireSpace (sp53)) :=
  propLogic71 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : T0Space (sp53) :=
  propLogic72 _ _ _ Shared02.fact395 Shared02.fact1128 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact442 : TopologyByExample.TDSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact370 Shared02.fact511 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact443 : ¬(T1Space (sp57)) :=
  propLogic25 _ _ _ Shared02.fact514 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact444 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact504 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact445 : ¬(T2Space (sp57)) :=
  propLogic25 _ _ _ Shared02.fact515 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact446 : TopologyByExample.DSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact388 Shared02.fact496 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact447 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact516 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact448 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact510 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact449 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic17 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact450 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic17 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact451 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic17 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact452 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic17 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact453 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact384 Shared02.fact494 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact454 : ¬(CompactSpace (sp57)) :=
  propLogic17 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact455 : LocallyCompactSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact382 Shared02.fact505 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact456 : PrespectralSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact383 Shared02.fact491 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact457 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic62 _ _ _ Shared02.fact376 Shared02.fact489 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic17 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact459 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact517 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact460 : ¬(Finite (sp57)) :=
  propLogic17 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact461 : ¬(Countable (sp57)) :=
  propLogic17 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact462 : FirstCountableTopology (sp57) :=
  propLogic62 _ _ _ Shared02.fact390 Shared02.fact503 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact463 : ¬(SecondCountableTopology (sp57)) :=
  propLogic17 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact464 : ¬(BaireSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact485 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact465 : T0Space (sp57) :=
  propLogic62 _ _ _ Shared02.fact395 Shared02.fact513 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact466 : TopologyByExample.TDSpace (sp69) :=
  propLogic24 _ _ _ Shared02.fact370 Shared03.fact392 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact467 : T1Space (sp69) :=
  propLogic24 _ _ _ Shared02.fact365 Shared03.fact351 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact468 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact469 : ¬(T2Space (sp69)) :=
  propLogic18 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact470 : TopologyByExample.DSpace (sp69) :=
  propLogic24 _ _ _ Shared02.fact388 Shared03.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact471 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact472 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact473 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic18 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact474 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact475 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact477 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic24 _ _ _ Shared02.fact384 Shared03.fact614 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact478 : ¬(CompactSpace (sp69)) :=
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact479 : LocallyCompactSpace (sp69) :=
  propLogic24 _ _ _ Shared02.fact382 Shared03.fact613 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact480 : PrespectralSpace (sp69) :=
  propLogic24 _ _ _ Shared02.fact383 Shared03.fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact481 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic24 _ _ _ Shared02.fact376 Shared02.fact488 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact482 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic23 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact483 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact484 : ¬(Finite (sp69)) :=
  propLogic18 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact485 : ¬(Countable (sp69)) :=
  propLogic23 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact486 : FirstCountableTopology (sp69) :=
  propLogic24 _ _ _ Shared02.fact390 Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact487 : ¬(SecondCountableTopology (sp69)) :=
  propLogic23 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact488 : ¬(BaireSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact489 : T0Space (sp69) :=
  propLogic24 _ _ _ Shared02.fact395 Shared03.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact490 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic20 _ _ fact370 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition491 : Nonempty (sp43) := by
  have h993 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h993
  have h992 : Nonempty (sp43) := inferInstance
  exact h992
private theorem fact492 : ¬(T1Space (sp20)) :=
  have _h994 : Nonempty (sp43) := condition491
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact493 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h997 : Nonempty (sp43) := condition491
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact494 : ¬(T2Space (sp20)) :=
  have _h1000 : Nonempty (sp43) := condition491
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact495 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic20 _ _ fact374 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact496 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic20 _ _ fact375 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact497 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic20 _ _ fact376 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact498 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic20 _ _ fact377 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact499 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic20 _ _ fact378 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact500 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic20 _ _ fact379 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact501 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic20 _ _ fact380 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact502 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic6 _ _ fact381 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact503 : CompactSpace (sp20) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact504 : LocallyCompactSpace (sp20) :=
  propLogic6 _ _ fact383 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact505 : PrespectralSpace (sp20) :=
  propLogic6 _ _ fact384 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact506 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic6 _ _ fact385 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic20 _ _ fact386 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1029 : Nonempty (sp43) := condition491
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact509 : ¬(Finite (sp20)) :=
  propLogic20 _ _ fact388 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact510 : ¬(Countable (sp20)) :=
  propLogic20 _ _ fact389 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact511 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact390 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact512 : ¬(SecondCountableTopology (sp20)) :=
  propLogic20 _ _ fact391 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact513 : ¬(BaireSpace (sp20)) :=
  propLogic20 _ _ fact392 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact514 : T0Space (sp20) :=
  propLogic6 _ _ fact393 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact515 : TopologyByExample.TDSpace (sp50) :=
  propLogic6 _ _ fact394 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition516 : Nonempty (sp66) := by
  have h1047 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h1047
  have h1046 : Nonempty (sp66) := inferInstance
  exact h1046
private theorem fact517 : ¬(T1Space (sp50)) :=
  have _h1048 : Nonempty (sp66) := condition516
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1051 : Nonempty (sp66) := condition516
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact519 : ¬(T2Space (sp50)) :=
  have _h1054 : Nonempty (sp66) := condition516
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact520 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic20 _ _ fact398 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact521 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic20 _ _ fact399 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact522 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic20 _ _ fact400 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic20 _ _ fact401 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic20 _ _ fact402 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic20 _ _ fact403 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic20 _ _ fact404 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact527 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic6 _ _ fact405 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact528 : CompactSpace (sp50) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact529 : LocallyCompactSpace (sp50) :=
  propLogic6 _ _ fact407 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact530 : PrespectralSpace (sp50) :=
  propLogic6 _ _ fact408 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic6 _ _ fact409 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic20 _ _ fact410 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1083 : Nonempty (sp66) := condition516
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact534 : ¬(Finite (sp50)) :=
  propLogic20 _ _ fact412 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact535 : ¬(Countable (sp50)) :=
  propLogic20 _ _ fact413 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact536 : FirstCountableTopology (sp50) :=
  propLogic6 _ _ fact414 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact537 : ¬(SecondCountableTopology (sp50)) :=
  propLogic20 _ _ fact415 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact538 : ¬(BaireSpace (sp50)) :=
  propLogic20 _ _ fact416 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact539 : T0Space (sp50) :=
  propLogic6 _ _ fact417 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact540 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact1168 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact541 : ¬(T1Space (sp45)) :=
  propLogic18 _ _ _ Shared02.fact359 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic18 _ _ _ Shared02.fact351 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact543 : ¬(T2Space (sp45)) :=
  propLogic18 _ _ _ Shared02.fact360 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact544 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic18 _ _ _ Shared02.fact348 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic18 _ _ _ Shared02.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic18 _ _ _ Shared02.fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic23 _ _ _ Shared03.fact1132 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic18 _ _ _ Shared02.fact354 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact1135 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact550 : TopologyByExample.CSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact1148 Shared02.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact551 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact1150 Shared02.fact346 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact552 : ¬(CompactSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact1145 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact553 : LocallyCompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact1149 Shared02.fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact554 : ¬(PrespectralSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact1134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact555 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact1141 Shared02.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic23 _ _ _ Shared01.fact907 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic18 _ _ _ Shared02.fact362 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact558 : ¬(Finite (sp45)) :=
  propLogic18 _ _ _ Shared02.fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact559 : ¬(Countable (sp45)) :=
  propLogic23 _ _ _ Shared03.fact1131 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact560 : FirstCountableTopology (sp45) :=
  propLogic24 _ _ _ Shared03.fact1157 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact561 : SecondCountableTopology (sp45) :=
  propLogic24 _ _ _ Shared03.fact1130 Shared02.fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact562 : ¬(BaireSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact1137 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact563 : T0Space (sp45) :=
  propLogic24 _ _ _ Shared03.fact1129 Shared02.fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact564 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic20 _ _ fact540 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition565 : Nonempty TopologyByExample.RealScottSpace := by
  have h1149 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition566 : Nonempty (sp45) := by
  have h1150 : Nonempty TopologyByExample.RealScottSpace := condition565
  let : Nonempty TopologyByExample.RealScottSpace := h1150
  have h1148 : Nonempty (sp45) := inferInstance
  exact h1148
private theorem fact567 : ¬(T1Space (sp22)) :=
  have _h1151 : Nonempty (sp45) := condition566
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact568 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1154 : Nonempty (sp45) := condition566
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact569 : ¬(T2Space (sp22)) :=
  have _h1157 : Nonempty (sp45) := condition566
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact570 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic20 _ _ fact544 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact571 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic20 _ _ fact545 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact572 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic20 _ _ fact546 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact573 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic20 _ _ fact547 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact574 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic20 _ _ fact548 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact575 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic20 _ _ fact549 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact576 : TopologyByExample.CSpace (sp22) :=
  propLogic6 _ _ fact550 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact577 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic6 _ _ fact551 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact578 : CompactSpace (sp22) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact579 : LocallyCompactSpace (sp22) :=
  propLogic6 _ _ fact553 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact580 : ¬(PrespectralSpace (sp22)) :=
  propLogic20 _ _ fact554 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact581 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic6 _ _ fact555 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact582 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic20 _ _ fact556 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact583 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1186 : Nonempty (sp45) := condition566
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact584 : ¬(Finite (sp22)) :=
  propLogic20 _ _ fact558 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact585 : ¬(Countable (sp22)) :=
  propLogic20 _ _ fact559 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact586 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact560 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact587 : SecondCountableTopology (sp22) :=
  propLogic6 _ _ fact561 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact588 : ¬(BaireSpace (sp22)) :=
  propLogic20 _ _ fact562 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact589 : T0Space (sp22) :=
  propLogic6 _ _ fact563 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact590 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic17 _ _ _ Shared02.fact897 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact591 : ¬(T1Space (sp0)) :=
  propLogic17 _ _ _ Shared02.fact903 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact592 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic17 _ _ _ Shared02.fact891 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact593 : ¬(T2Space (sp0)) :=
  propLogic17 _ _ _ Shared02.fact908 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact594 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic23 _ _ _ Shared03.fact155 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact595 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic25 _ _ _ fact594 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact596 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic23 _ _ _ Shared03.fact941 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic25 _ _ _ fact596 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic23 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic25 _ _ _ fact598 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic17 _ _ _ Shared02.fact864 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact601 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic18 _ _ _ Shared02.fact354 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic25 _ _ _ fact601 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact603 : TopologyByExample.BSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact1064 Shared02.fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact604 : TopologyByExample.BSpace (sp0) :=
  propLogic62 _ _ _ Shared02.fact867 fact603 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact605 : TopologyByExample.CSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact1067 Shared02.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact606 : TopologyByExample.CSpace (sp0) :=
  propLogic62 _ _ _ Shared02.fact870 fact605 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact607 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact141 Shared02.fact346 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact608 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic62 _ _ _ Shared02.fact879 fact607 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact609 : ¬(CompactSpace (sp0)) :=
  propLogic17 _ _ _ Shared02.fact873 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact610 : LocallyCompactSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact140 Shared02.fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact611 : LocallyCompactSpace (sp0) :=
  propLogic62 _ _ _ Shared02.fact892 fact610 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact612 : PrespectralSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact673 Shared02.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact613 : PrespectralSpace (sp0) :=
  propLogic62 _ _ _ Shared02.fact876 fact612 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact614 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic24 _ _ _ Shared02.fact324 Shared02.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact615 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic62 _ _ _ Shared02.fact872 fact614 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic17 _ _ _ Shared02.fact893 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic17 _ _ _ Shared02.fact909 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact618 : ¬(Finite (sp0)) :=
  propLogic17 _ _ _ Shared02.fact882 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact619 : ¬(Countable (sp0)) :=
  propLogic17 _ _ _ Shared02.fact880 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact620 : FirstCountableTopology (sp47) :=
  propLogic24 _ _ _ Shared03.fact932 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact621 : FirstCountableTopology (sp0) :=
  propLogic62 _ _ _ Shared02.fact885 fact620 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact622 : SecondCountableTopology (sp47) :=
  propLogic24 _ _ _ Shared03.fact939 Shared02.fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact623 : SecondCountableTopology (sp0) :=
  propLogic62 _ _ _ Shared02.fact895 fact622 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact624 : ¬(BaireSpace (sp47)) :=
  propLogic23 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact625 : ¬(BaireSpace (sp0)) :=
  propLogic25 _ _ _ fact624 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact626 : T0Space (sp47) :=
  propLogic24 _ _ _ Shared03.fact198 Shared02.fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact627 : T0Space (sp0) :=
  propLogic62 _ _ _ Shared02.fact898 fact626 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp47)))
private theorem fact628 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic70 _ _ _ Shared02.fact896 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact629 : ¬(T1Space (sp11)) :=
  propLogic70 _ _ _ Shared00.fact453 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact630 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic70 _ _ _ Shared00.fact455 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact631 : ¬(T2Space (sp11)) :=
  propLogic70 _ _ _ Shared00.fact458 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact632 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic71 _ _ _ fact594 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact633 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic71 _ _ _ fact596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact634 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic71 _ _ _ fact598 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact635 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic70 _ _ _ Shared02.fact863 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact636 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic71 _ _ _ fact601 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact637 : TopologyByExample.BSpace (sp11) :=
  propLogic72 _ _ _ Shared02.fact866 fact603 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact638 : TopologyByExample.CSpace (sp11) :=
  propLogic72 _ _ _ Shared02.fact869 fact605 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact639 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic72 _ _ _ Shared02.fact878 fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact640 : CompactSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact671 Shared02.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact641 : CompactSpace (sp11) :=
  propLogic72 _ _ _ Shared00.fact447 fact640 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact642 : LocallyCompactSpace (sp11) :=
  propLogic72 _ _ _ Shared02.fact877 fact610 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact643 : PrespectralSpace (sp11) :=
  propLogic72 _ _ _ Shared02.fact875 fact612 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact644 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic72 _ _ _ Shared02.fact871 fact614 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact645 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic70 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact646 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic70 _ _ _ Shared00.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact647 : ¬(Finite (sp11)) :=
  propLogic70 _ _ _ Shared00.fact450 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact648 : ¬(Countable (sp11)) :=
  propLogic70 _ _ _ Shared02.fact862 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact649 : FirstCountableTopology (sp11) :=
  propLogic72 _ _ _ Shared02.fact884 fact620 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact650 : SecondCountableTopology (sp11) :=
  propLogic72 _ _ _ Shared02.fact861 fact622 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact651 : ¬(BaireSpace (sp11)) :=
  propLogic71 _ _ _ fact624 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact652 : T0Space (sp11) :=
  propLogic72 _ _ _ Shared02.fact860 fact626 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp47)))
private theorem fact653 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic17 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact654 : ¬(T1Space (sp8)) :=
  propLogic17 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact655 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact656 : ¬(T2Space (sp8)) :=
  propLogic17 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact657 : TopologyByExample.DSpace (sp8) :=
  propLogic62 _ _ _ Shared02.fact1098 Shared02.fact1024 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact658 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic17 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact659 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic17 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact660 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic17 _ _ _ Shared02.fact1050 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact661 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic17 _ _ _ Shared02.fact1116 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact662 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic17 _ _ _ Shared02.fact1052 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact663 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic17 _ _ _ Shared02.fact1054 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact664 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic62 _ _ _ Shared02.fact1088 Shared03.fact138 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact665 : ¬(CompactSpace (sp8)) :=
  propLogic25 _ _ _ Shared03.fact124 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact666 : LocallyCompactSpace (sp8) :=
  propLogic62 _ _ _ Shared02.fact1109 Shared03.fact170 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact667 : PrespectralSpace (sp8) :=
  propLogic62 _ _ _ Shared02.fact1083 Shared02.fact1001 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact668 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic25 _ _ _ Shared03.fact117 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic25 _ _ _ Shared03.fact176 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact623 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact671 : ¬(Finite (sp8)) :=
  propLogic17 _ _ _ Shared02.fact1100 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact672 : Countable (sp8) :=
  propLogic62 _ _ _ Shared00.fact597 Shared03.fact149 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact673 : FirstCountableTopology (sp8) :=
  propLogic62 _ _ _ Shared02.fact1106 Shared02.fact1015 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact674 : SecondCountableTopology (sp8) :=
  propLogic62 _ _ _ Shared02.fact1119 Shared02.fact1029 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact675 : ¬(BaireSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact676 : T0Space (sp8) :=
  propLogic62 _ _ _ Shared02.fact1128 Shared03.fact197 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp59)))
private theorem fact677 : TopologyByExample.TDSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact261 Shared03.fact652 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact678 : ¬(T1Space (sp41)) :=
  propLogic70 _ _ _ Shared03.fact263 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact679 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic70 _ _ _ Shared03.fact253 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact680 : ¬(T2Space (sp41)) :=
  propLogic70 _ _ _ Shared03.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact681 : TopologyByExample.DSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact247 Shared03.fact637 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact682 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact683 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic71 _ _ _ Shared03.fact651 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact684 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic71 _ _ _ Shared03.fact627 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact685 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic71 _ _ _ Shared03.fact649 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact686 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic71 _ _ _ Shared03.fact630 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact687 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic71 _ _ _ Shared03.fact632 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact688 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact134 Shared03.fact635 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact689 : ¬(CompactSpace (sp41)) :=
  propLogic70 _ _ _ Shared03.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact690 : LocallyCompactSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact133 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact691 : PrespectralSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact245 fact310 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact692 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic71 _ _ _ Shared03.fact633 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact693 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic70 _ _ _ Shared03.fact175 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact694 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic70 _ _ _ Shared03.fact252 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact695 : ¬(Finite (sp41)) :=
  propLogic70 _ _ _ Shared03.fact248 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact696 : Countable (sp41) :=
  propLogic72 _ _ _ Shared03.fact147 Shared03.fact636 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact697 : FirstCountableTopology (sp41) :=
  propLogic72 _ _ _ Shared03.fact249 Shared03.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact698 : SecondCountableTopology (sp41) :=
  propLogic72 _ _ _ Shared03.fact258 Shared03.fact650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact699 : ¬(BaireSpace (sp41)) :=
  propLogic71 _ _ _ Shared03.fact631 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact700 : T0Space (sp41) :=
  propLogic72 _ _ _ Shared03.fact195 Shared03.fact653 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact701 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact702 : ¬(T1Space (sp7)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact703 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact704 : ¬(T2Space (sp7)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact705 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic70 _ _ _ Shared03.fact155 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact706 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic18 _ _ _ fact705 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact707 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic70 _ _ _ Shared03.fact941 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact708 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic18 _ _ _ fact707 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact709 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic70 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact710 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic18 _ _ _ fact709 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact711 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact712 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact937 Shared02.fact1025 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact713 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic24 _ _ _ Shared02.fact925 fact712 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact714 : TopologyByExample.BSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact1064 Shared01.fact687 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact715 : TopologyByExample.BSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact128 fact714 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact716 : TopologyByExample.CSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact1067 Shared02.fact1022 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact717 : TopologyByExample.CSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact129 fact716 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact718 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact141 Shared03.fact138 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact719 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact131 fact718 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact720 : ¬(CompactSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact124 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact721 : ¬(CompactSpace (sp7)) :=
  propLogic18 _ _ _ fact720 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact722 : LocallyCompactSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact140 Shared03.fact170 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact723 : LocallyCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact130 fact722 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact724 : PrespectralSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact673 Shared02.fact1001 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact725 : PrespectralSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact510 fact724 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact726 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact117 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact727 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic18 _ _ _ fact726 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact728 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact176 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact729 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic18 _ _ _ fact728 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact730 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact731 : ¬(Finite (sp7)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact732 : Countable (sp32) :=
  propLogic72 _ _ _ Shared03.fact150 Shared03.fact149 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact733 : Countable (sp7) :=
  propLogic24 _ _ _ Shared03.fact146 fact732 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact734 : FirstCountableTopology (sp32) :=
  propLogic72 _ _ _ Shared03.fact932 Shared02.fact1015 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact735 : FirstCountableTopology (sp7) :=
  propLogic24 _ _ _ Shared03.fact516 fact734 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact736 : SecondCountableTopology (sp32) :=
  propLogic72 _ _ _ Shared03.fact939 Shared02.fact1029 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact737 : SecondCountableTopology (sp7) :=
  propLogic24 _ _ _ Shared03.fact515 fact736 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact738 : ¬(BaireSpace (sp32)) :=
  propLogic70 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact739 : ¬(BaireSpace (sp7)) :=
  propLogic18 _ _ _ fact738 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact740 : T0Space (sp32) :=
  propLogic72 _ _ _ Shared03.fact198 Shared03.fact197 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact741 : T0Space (sp7) :=
  propLogic24 _ _ _ Shared03.fact98 fact740 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact742 : TopologyByExample.TDSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact686 Shared01.fact728 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact743 : ¬(T1Space (sp32)) :=
  propLogic70 _ _ _ Shared03.fact689 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact744 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic70 _ _ _ Shared03.fact1093 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact745 : ¬(T2Space (sp32)) :=
  propLogic70 _ _ _ Shared03.fact1102 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact746 : AlexandrovDiscrete (sp32) :=
  propLogic72 _ _ _ Shared03.fact139 Shared01.fact685 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic70 _ _ _ Shared03.fact1106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact748 : ¬(Finite (sp32)) :=
  propLogic70 _ _ _ Shared03.fact1092 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact749 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic70 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact750 : ¬(T1Space (sp37)) :=
  propLogic70 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic70 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact752 : ¬(T2Space (sp37)) :=
  propLogic70 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact753 : TopologyByExample.DSpace (sp37) :=
  propLogic72 _ _ _ Shared03.fact500 Shared03.fact637 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact755 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic71 _ _ _ Shared03.fact651 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact756 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic70 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic71 _ _ _ Shared03.fact649 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic71 _ _ _ Shared03.fact630 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic71 _ _ _ Shared03.fact632 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact760 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic72 _ _ _ Shared03.fact131 Shared03.fact635 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact761 : CompactSpace (sp37) :=
  propLogic72 _ _ _ Shared03.fact508 Shared03.fact634 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact762 : LocallyCompactSpace (sp37) :=
  propLogic72 _ _ _ Shared03.fact130 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact763 : PrespectralSpace (sp37) :=
  propLogic72 _ _ _ Shared03.fact510 fact310 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact764 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic71 _ _ _ Shared03.fact633 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic71 _ _ _ Shared03.fact647 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic70 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact767 : ¬(Finite (sp37)) :=
  propLogic70 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact768 : Countable (sp37) :=
  propLogic72 _ _ _ Shared03.fact146 Shared03.fact636 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact769 : FirstCountableTopology (sp37) :=
  propLogic72 _ _ _ Shared03.fact516 Shared03.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact770 : SecondCountableTopology (sp37) :=
  propLogic72 _ _ _ Shared03.fact515 Shared03.fact650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact771 : ¬(BaireSpace (sp37)) :=
  propLogic71 _ _ _ Shared03.fact631 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact772 : T0Space (sp37) :=
  propLogic72 _ _ _ Shared03.fact98 Shared03.fact653 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact773 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1065 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact774 : ¬(T1Space (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1067 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact775 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact776 : ¬(T2Space (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1068 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact777 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic25 _ _ _ fact594 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact778 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic25 _ _ _ fact596 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact779 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic25 _ _ _ fact598 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1046 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact781 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic25 _ _ _ fact601 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact782 : TopologyByExample.BSpace (sp2) :=
  propLogic62 _ _ _ Shared01.fact1047 fact603 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact783 : TopologyByExample.CSpace (sp2) :=
  propLogic62 _ _ _ Shared01.fact1048 fact605 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact784 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic62 _ _ _ Shared01.fact1055 fact607 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact785 : ¬(CompactSpace (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1052 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact786 : LocallyCompactSpace (sp2) :=
  propLogic62 _ _ _ Shared01.fact1062 fact610 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact787 : PrespectralSpace (sp2) :=
  propLogic62 _ _ _ Shared01.fact1054 fact612 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact788 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic62 _ _ _ Shared01.fact1051 fact614 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact789 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1063 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1069 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact791 : ¬(Finite (sp2)) :=
  propLogic17 _ _ _ Shared01.fact1057 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact792 : Countable (sp47) :=
  propLogic24 _ _ _ Shared03.fact150 Shared02.fact347 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact793 : Countable (sp2) :=
  propLogic62 _ _ _ Shared01.fact1056 fact792 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact794 : FirstCountableTopology (sp2) :=
  propLogic62 _ _ _ Shared01.fact1060 fact620 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact795 : SecondCountableTopology (sp2) :=
  propLogic62 _ _ _ Shared01.fact1064 fact622 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact796 : ¬(BaireSpace (sp2)) :=
  propLogic25 _ _ _ fact624 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact797 : T0Space (sp2) :=
  propLogic62 _ _ _ Shared01.fact1066 fact626 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp47)))
private theorem fact798 : TopologyByExample.TDSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact686 Shared02.fact357 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact799 : TopologyByExample.TDSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact261 fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact800 : ¬(T1Space (sp18)) :=
  propLogic23 _ _ _ Shared03.fact263 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact801 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic23 _ _ _ Shared03.fact253 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact802 : ¬(T2Space (sp18)) :=
  propLogic23 _ _ _ Shared03.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact803 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic18 _ _ _ fact594 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact804 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic18 _ _ _ fact596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact805 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic18 _ _ _ fact598 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact806 : AlexandrovDiscrete (sp47) :=
  propLogic24 _ _ _ Shared03.fact139 Shared02.fact339 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact807 : AlexandrovDiscrete (sp18) :=
  propLogic24 _ _ _ Shared03.fact132 fact806 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact808 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic18 _ _ _ fact601 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact809 : TopologyByExample.BSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact240 fact603 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact810 : TopologyByExample.CSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact243 fact605 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact811 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact134 fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact812 : ¬(CompactSpace (sp18)) :=
  propLogic23 _ _ _ Shared03.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact813 : LocallyCompactSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact133 fact610 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact814 : PrespectralSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact245 fact612 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact815 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact244 fact614 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact816 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic23 _ _ _ Shared03.fact175 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact817 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic23 _ _ _ Shared03.fact252 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact818 : ¬(Finite (sp18)) :=
  propLogic23 _ _ _ Shared03.fact248 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact819 : Countable (sp18) :=
  propLogic24 _ _ _ Shared03.fact147 fact792 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact820 : FirstCountableTopology (sp18) :=
  propLogic24 _ _ _ Shared03.fact249 fact620 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact821 : SecondCountableTopology (sp18) :=
  propLogic24 _ _ _ Shared03.fact258 fact622 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact822 : ¬(BaireSpace (sp18)) :=
  propLogic18 _ _ _ fact624 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact823 : T0Space (sp18) :=
  propLogic24 _ _ _ Shared03.fact195 fact626 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp47)))
private theorem fact824 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact825 : ¬(T1Space (sp14)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact826 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact827 : ¬(T2Space (sp14)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact828 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic18 _ _ _ fact594 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact829 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ _ fact596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact830 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ _ fact598 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact831 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact832 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic18 _ _ _ fact601 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact833 : TopologyByExample.BSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact128 fact603 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact834 : TopologyByExample.CSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact129 fact605 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact835 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact131 fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact836 : CompactSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact508 fact640 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact837 : LocallyCompactSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact130 fact610 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact838 : PrespectralSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact510 fact612 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact839 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic24 _ _ _ Shared02.fact61 fact614 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact840 : TopologicalSpace.NoetherianSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact667 Shared02.fact353 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact841 : TopologicalSpace.NoetherianSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact507 fact840 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact842 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact843 : ¬(Finite (sp14)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact844 : Countable (sp14) :=
  propLogic24 _ _ _ Shared03.fact146 fact792 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact845 : FirstCountableTopology (sp14) :=
  propLogic24 _ _ _ Shared03.fact516 fact620 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact846 : SecondCountableTopology (sp14) :=
  propLogic24 _ _ _ Shared03.fact515 fact622 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact847 : ¬(BaireSpace (sp14)) :=
  propLogic18 _ _ _ fact624 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact848 : T0Space (sp14) :=
  propLogic24 _ _ _ Shared03.fact98 fact626 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact849 : ¬(T1Space (sp47)) :=
  propLogic23 _ _ _ Shared03.fact689 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact850 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic23 _ _ _ Shared03.fact1093 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact851 : ¬(T2Space (sp47)) :=
  propLogic23 _ _ _ Shared03.fact1102 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact852 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic23 _ _ _ Shared03.fact1106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact853 : ¬(Finite (sp47)) :=
  propLogic23 _ _ _ Shared03.fact1092 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact854 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic17 _ _ _ Shared00.fact676 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact855 : ¬(T1Space (sp24)) :=
  propLogic17 _ _ _ Shared00.fact680 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic17 _ _ _ Shared00.fact668 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact857 : ¬(T2Space (sp24)) :=
  propLogic17 _ _ _ Shared00.fact682 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact858 : TopologyByExample.DSpace (sp24) :=
  propLogic62 _ _ _ Shared00.fact662 fact28 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact859 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic17 _ _ _ Shared00.fact683 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact860 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic17 _ _ _ Shared00.fact674 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic17 _ _ _ Shared00.fact628 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact862 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic17 _ _ _ Shared00.fact672 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic17 _ _ _ Shared00.fact635 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic17 _ _ _ Shared00.fact643 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact865 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic62 _ _ _ Shared00.fact655 Shared01.fact762 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact866 : ¬(CompactSpace (sp24)) :=
  propLogic25 _ _ _ Shared01.fact750 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact867 : LocallyCompactSpace (sp24) :=
  propLogic62 _ _ _ Shared00.fact669 Shared01.fact763 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact868 : PrespectralSpace (sp24) :=
  propLogic62 _ _ _ Shared00.fact651 Shared01.fact760 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact869 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic25 _ _ _ Shared01.fact748 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact870 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic25 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic17 _ _ _ Shared00.fact686 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact872 : ¬(Finite (sp24)) :=
  propLogic17 _ _ _ Shared00.fact665 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact873 : ¬(Countable (sp24)) :=
  propLogic17 _ _ _ Shared00.fact659 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact874 : ¬(FirstCountableTopology (sp24)) :=
  propLogic17 _ _ _ Shared00.fact666 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact875 : ¬(SecondCountableTopology (sp24)) :=
  propLogic17 _ _ _ Shared00.fact673 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact876 : BaireSpace (sp24) :=
  propLogic62 _ _ _ Shared00.fact642 Shared01.fact747 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact877 : T0Space (sp24) :=
  propLogic62 _ _ _ Shared00.fact678 Shared01.fact766 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp63)))
private theorem fact878 : TopologyByExample.TDSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact370 Shared01.fact665 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact879 : ¬(T1Space (sp49)) :=
  propLogic71 _ _ _ Shared01.fact667 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic71 _ _ _ Shared01.fact662 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact881 : ¬(T2Space (sp49)) :=
  propLogic71 _ _ _ Shared01.fact668 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact882 : TopologyByExample.DSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact388 Shared01.fact660 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact883 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic71 _ _ _ Shared01.fact669 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact884 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic71 _ _ _ Shared01.fact664 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact885 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact889 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact384 Shared01.fact658 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact890 : ¬(CompactSpace (sp49)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact891 : LocallyCompactSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact382 Shared01.fact663 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact892 : PrespectralSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact383 Shared01.fact657 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact893 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic71 _ _ _ Shared01.fact655 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic71 _ _ _ Shared01.fact670 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact896 : ¬(Finite (sp49)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact897 : ¬(Countable (sp49)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact898 : ¬(FirstCountableTopology (sp49)) :=
  propLogic71 _ _ _ Shared01.fact661 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact899 : ¬(SecondCountableTopology (sp49)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact900 : BaireSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact374 Shared01.fact654 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact901 : T0Space (sp49) :=
  propLogic72 _ _ _ Shared02.fact395 Shared01.fact666 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact902 : TopologyByExample.TDSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact370 Shared02.fact684 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact903 : T1Space (sp52) :=
  propLogic72 _ _ _ Shared02.fact365 Shared02.fact687 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic71 _ _ _ Shared02.fact674 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact905 : ¬(T2Space (sp52)) :=
  propLogic71 _ _ _ Shared02.fact688 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact906 : TopologyByExample.DSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact388 Shared02.fact670 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact907 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic71 _ _ _ Shared02.fact689 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact908 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic71 _ _ _ Shared02.fact682 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact909 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact913 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact384 Shared02.fact665 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact914 : ¬(CompactSpace (sp52)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact915 : LocallyCompactSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact382 Shared02.fact675 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact916 : PrespectralSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact383 Shared02.fact662 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact917 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic71 _ _ _ Shared02.fact657 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact918 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic71 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact920 : ¬(Finite (sp52)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact921 : ¬(Countable (sp52)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact922 : ¬(FirstCountableTopology (sp52)) :=
  propLogic71 _ _ _ Shared02.fact673 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact923 : ¬(SecondCountableTopology (sp52)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact924 : BaireSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact374 Shared02.fact655 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact925 : T0Space (sp52) :=
  propLogic72 _ _ _ Shared02.fact395 Shared02.fact686 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact926 : TopologyByExample.TDSpace (sp28) :=
  propLogic6 _ _ fact97 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition927 : Nonempty (sp54) := by
  have h1876 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h1876
  have h1875 : Nonempty (sp54) := inferInstance
  exact h1875
private theorem fact928 : ¬(T1Space (sp28)) :=
  have _h1877 : Nonempty (sp54) := condition927
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact929 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1880 : Nonempty (sp54) := condition927
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact930 : ¬(T2Space (sp28)) :=
  have _h1883 : Nonempty (sp54) := condition927
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact931 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic20 _ _ fact101 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact932 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic20 _ _ fact102 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact933 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic20 _ _ fact103 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact934 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic19 _ _ fact104 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact935 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic29 _ _ _ fact105 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact936 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic20 _ _ fact106 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact937 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic20 _ _ fact107 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact938 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic6 _ _ fact108 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact939 : ¬(CompactSpace (sp28)) :=
  propLogic20 _ _ fact109 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact940 : LocallyCompactSpace (sp28) :=
  propLogic6 _ _ fact110 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact941 : PrespectralSpace (sp28) :=
  propLogic6 _ _ fact111 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact942 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic6 _ _ fact112 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact943 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic20 _ _ fact113 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact944 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1912 : Nonempty (sp54) := condition927
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact945 : ¬(Finite (sp28)) :=
  propLogic20 _ _ fact115 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact946 : ¬(Countable (sp28)) :=
  propLogic20 _ _ fact116 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact947 : ¬(FirstCountableTopology (sp28)) :=
  propLogic20 _ _ fact117 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact948 : ¬(SecondCountableTopology (sp28)) :=
  propLogic20 _ _ fact118 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact949 : BaireSpace (sp28) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact950 : T0Space (sp28) :=
  propLogic6 _ _ fact120 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact951 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic71 _ _ _ Shared00.fact676 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact952 : ¬(T1Space (sp55)) :=
  propLogic71 _ _ _ Shared00.fact680 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact953 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic71 _ _ _ Shared00.fact668 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact954 : ¬(T2Space (sp55)) :=
  propLogic71 _ _ _ Shared00.fact682 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact955 : TopologyByExample.DSpace (sp55) :=
  propLogic72 _ _ _ Shared02.fact388 Shared00.fact662 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact956 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic71 _ _ _ Shared00.fact683 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact957 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic71 _ _ _ Shared00.fact674 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact958 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact959 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact960 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact961 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact962 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic72 _ _ _ Shared02.fact384 Shared00.fact655 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact963 : ¬(CompactSpace (sp55)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact964 : LocallyCompactSpace (sp55) :=
  propLogic72 _ _ _ Shared02.fact382 Shared00.fact669 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact965 : PrespectralSpace (sp55) :=
  propLogic72 _ _ _ Shared02.fact383 Shared00.fact651 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact966 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic72 _ _ _ Shared02.fact376 Shared00.fact646 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact967 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact968 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic71 _ _ _ Shared00.fact686 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact969 : ¬(Finite (sp55)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact970 : ¬(Countable (sp55)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact971 : ¬(FirstCountableTopology (sp55)) :=
  propLogic71 _ _ _ Shared00.fact666 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact972 : ¬(SecondCountableTopology (sp55)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact973 : BaireSpace (sp55) :=
  propLogic72 _ _ _ Shared02.fact374 Shared00.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact974 : T0Space (sp55) :=
  propLogic72 _ _ _ Shared02.fact395 Shared00.fact678 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact975 : TopologyByExample.TDSpace (sp58) :=
  propLogic62 _ _ _ Shared02.fact370 Shared03.fact331 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact976 : ¬(T1Space (sp58)) :=
  propLogic25 _ _ _ Shared03.fact334 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact977 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic25 _ _ _ Shared03.fact324 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact978 : ¬(T2Space (sp58)) :=
  propLogic25 _ _ _ Shared03.fact335 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact979 : TopologyByExample.DSpace (sp58) :=
  propLogic62 _ _ _ Shared02.fact388 Shared03.fact318 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact980 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic25 _ _ _ Shared03.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact981 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic25 _ _ _ Shared03.fact330 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact982 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic17 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact983 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic17 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact984 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic17 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact985 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic17 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact986 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic62 _ _ _ Shared02.fact384 Shared03.fact313 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact987 : ¬(CompactSpace (sp58)) :=
  propLogic17 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact988 : LocallyCompactSpace (sp58) :=
  propLogic62 _ _ _ Shared02.fact382 Shared03.fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact989 : PrespectralSpace (sp58) :=
  propLogic62 _ _ _ Shared02.fact383 Shared03.fact310 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact990 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic62 _ _ _ Shared02.fact376 Shared03.fact308 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact991 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic17 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact992 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic25 _ _ _ Shared03.fact337 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact993 : ¬(Finite (sp58)) :=
  propLogic17 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact994 : ¬(Countable (sp58)) :=
  propLogic17 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact995 : ¬(FirstCountableTopology (sp58)) :=
  propLogic25 _ _ _ Shared03.fact322 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact996 : ¬(SecondCountableTopology (sp58)) :=
  propLogic17 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact997 : BaireSpace (sp58) :=
  propLogic62 _ _ _ Shared02.fact374 Shared03.fact304 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact998 : T0Space (sp58) :=
  propLogic62 _ _ _ Shared02.fact395 Shared03.fact333 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact999 : TopologyByExample.TDSpace (sp70) :=
  propLogic24 _ _ _ Shared02.fact370 Shared03.fact326 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1000 : T1Space (sp70) :=
  propLogic24 _ _ _ Shared02.fact365 Shared03.fact296 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1001 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact680 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1002 : ¬(T2Space (sp70)) :=
  propLogic18 _ _ _ Shared03.fact691 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1003 : TopologyByExample.DSpace (sp70) :=
  propLogic24 _ _ _ Shared02.fact388 Shared03.fact297 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1004 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact298 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1005 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact299 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1006 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic18 _ _ _ Shared03.fact294 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1007 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact327 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1008 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact301 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1009 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact300 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1010 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic24 _ _ _ Shared02.fact384 Shared03.fact312 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1011 : ¬(CompactSpace (sp70)) :=
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1012 : LocallyCompactSpace (sp70) :=
  propLogic24 _ _ _ Shared02.fact382 Shared03.fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1013 : PrespectralSpace (sp70) :=
  propLogic24 _ _ _ Shared02.fact383 Shared03.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1014 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic24 _ _ _ Shared02.fact376 Shared03.fact307 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1015 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic23 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1016 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic18 _ _ _ Shared03.fact695 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1017 : ¬(Finite (sp70)) :=
  propLogic18 _ _ _ Shared03.fact320 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1018 : ¬(Countable (sp70)) :=
  propLogic18 _ _ _ Shared03.fact316 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1019 : ¬(FirstCountableTopology (sp70)) :=
  propLogic18 _ _ _ Shared03.fact293 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1020 : ¬(SecondCountableTopology (sp70)) :=
  propLogic18 _ _ _ Shared03.fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1021 : BaireSpace (sp70) :=
  propLogic24 _ _ _ Shared02.fact374 Shared03.fact303 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1022 : T0Space (sp70) :=
  propLogic24 _ _ _ Shared02.fact395 Shared03.fact332 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1023 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic25 _ _ _ Shared02.fact636 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1024 : ¬(T1Space (sp67)) :=
  propLogic25 _ _ _ Shared01.fact648 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1025 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic25 _ _ _ Shared00.fact862 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1026 : ¬(T2Space (sp67)) :=
  propLogic25 _ _ _ Shared00.fact868 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1027 : TopologyByExample.DSpace (sp67) :=
  propLogic62 _ _ _ Shared02.fact388 Shared01.fact634 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1028 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic62 _ _ _ Shared02.fact396 Shared02.fact613 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1029 : TopologyByExample.SoberSpace (sp67) :=
  propLogic62 _ _ _ Shared02.fact394 Shared02.fact612 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1030 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic17 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1031 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic17 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1032 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic17 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1033 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic17 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1034 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic62 _ _ _ Shared02.fact384 Shared02.fact621 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1035 : ¬(CompactSpace (sp67)) :=
  propLogic17 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1036 : LocallyCompactSpace (sp67) :=
  propLogic62 _ _ _ Shared02.fact382 Shared02.fact611 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1037 : PrespectralSpace (sp67) :=
  propLogic62 _ _ _ Shared02.fact383 Shared02.fact610 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1038 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic62 _ _ _ Shared02.fact376 Shared00.fact948 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1039 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic17 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1040 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic25 _ _ _ Shared00.fact952 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1041 : ¬(Finite (sp67)) :=
  propLogic17 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1042 : ¬(Countable (sp67)) :=
  propLogic17 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1043 : ¬(FirstCountableTopology (sp67)) :=
  propLogic25 _ _ _ Shared02.fact602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1044 : ¬(SecondCountableTopology (sp67)) :=
  propLogic17 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1045 : BaireSpace (sp67) :=
  propLogic62 _ _ _ Shared02.fact374 Shared00.fact947 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1046 : T0Space (sp67) :=
  propLogic62 _ _ _ Shared02.fact395 Shared02.fact638 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1047 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic20 _ _ fact169 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1048 : ¬(T1Space (sp15)) :=
  have _h2121 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1049 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2124 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1050 : ¬(T2Space (sp15)) :=
  have _h2127 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1051 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic20 _ _ fact173 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1052 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic20 _ _ fact174 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1053 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic20 _ _ fact175 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1054 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic19 _ _ fact176 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1055 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic29 _ _ _ fact177 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1056 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic20 _ _ fact178 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1057 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic20 _ _ fact179 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1058 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic20 _ _ fact180 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1059 : ¬(CompactSpace (sp15)) :=
  propLogic20 _ _ fact181 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1060 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic20 _ _ fact182 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1061 : ¬(PrespectralSpace (sp15)) :=
  propLogic20 _ _ fact183 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1062 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic6 _ _ fact184 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1063 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic20 _ _ fact185 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1064 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2156 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1065 : ¬(Finite (sp15)) :=
  propLogic20 _ _ fact187 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1066 : Countable (sp15) :=
  propLogic6 _ _ fact188 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1067 : ¬(FirstCountableTopology (sp15)) :=
  propLogic20 _ _ fact189 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1068 : ¬(SecondCountableTopology (sp15)) :=
  propLogic20 _ _ fact190 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1069 : BaireSpace (sp15) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1070 : T0Space (sp15) :=
  propLogic6 _ _ fact192 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1071 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic41 _ _ fact193 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1072 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic41 _ _ fact199 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1073 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1072 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp3)))
private theorem fact1074 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic41 _ _ fact200 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1075 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic3 _ _ fact1074 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1076 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1077 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h2185 : Nonempty (sp39) := condition195
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1078 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic26 _ _ fact1077 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1079 : ¬(T2Space (sp3)) :=
  propLogic34 _ _ _ fact1076 fact1078 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1080 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic41 _ _ fact201 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1081 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic26 _ _ fact202 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1082 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic97 _ _ _ fact203 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1083 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic41 _ _ fact204 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1084 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic41 _ _ fact205 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1085 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic41 _ _ fact206 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1086 : CompactSpace (sp3) :=
  propLogic42 _ _ fact207 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1087 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic41 _ _ fact208 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1088 : ¬(PrespectralSpace (sp3)) :=
  propLogic41 _ _ fact209 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1089 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic42 _ _ fact210 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1090 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic41 _ _ fact211 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1091 : LocallyPathConnectedSpace (sp3) :=
  propLogic21 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp17)))
private theorem fact1092 : LocallyConnectedSpace (sp3) :=
  propLogic5 _ _ fact1091 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1093 : CountablyCompactSpace (sp17) :=
  propLogic21 _ («conditional_rule.open-extension-countably-compact» (X := (sp39)))
private theorem fact1094 : CountablyCompactSpace (sp3) :=
  propLogic42 _ _ fact1093 («conditional_rule.closed-extension-countably-compact» (X := (sp17)))
private theorem fact1095 : ¬(FirstCountableTopology (sp3)) :=
  propLogic41 _ _ fact215 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1096 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic32 _ _ _ fact1094 fact1095 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1097 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ fact1092 fact1096 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1098 : ¬(Finite (sp3)) :=
  propLogic41 _ _ fact213 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1099 : Countable (sp3) :=
  propLogic42 _ _ fact214 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1100 : ¬(SecondCountableTopology (sp3)) :=
  propLogic41 _ _ fact216 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1101 : BaireSpace (sp3) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1102 : T0Space (sp3) :=
  propLogic42 _ _ fact218 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1103 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact602 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1104 : ¬(T1Space (sp6)) :=
  propLogic18 _ _ _ Shared03.fact604 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact597 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1106 : ¬(T2Space (sp6)) :=
  propLogic18 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1107 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact594 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact606 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1109 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact601 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1110 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic18 _ _ _ Shared03.fact584 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact599 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1112 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2255 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2256 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic18 _ _ _ Shared03.fact347 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1113 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic23 _ _ _ fact1112 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1114 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2261 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2262 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic18 _ _ _ Shared03.fact346 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1115 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic23 _ _ _ fact1114 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1116 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic24 _ _ _ Shared01.fact762 Shared03.fact592 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : ¬(CompactSpace (sp6)) :=
  propLogic23 _ _ _ Shared01.fact750 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1118 : LocallyCompactSpace (sp6) :=
  propLogic24 _ _ _ Shared01.fact763 Shared03.fact598 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : PrespectralSpace (sp6) :=
  propLogic24 _ _ _ Shared01.fact760 Shared03.fact591 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1120 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic23 _ _ _ Shared01.fact748 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1121 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic23 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1122 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : ¬(Finite (sp6)) :=
  propLogic18 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : ¬(Countable (sp6)) :=
  propLogic18 _ _ _ Shared03.fact593 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : FirstCountableTopology (sp6) :=
  propLogic24 _ _ _ fact290 Shared03.fact596 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : ¬(SecondCountableTopology (sp6)) :=
  propLogic18 _ _ _ Shared03.fact600 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1127 : BaireSpace (sp6) :=
  propLogic24 _ _ _ Shared01.fact747 Shared03.fact586 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : T0Space (sp6) :=
  propLogic24 _ _ _ Shared01.fact766 Shared03.fact603 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1129 : TopologyByExample.TDSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact370 Shared02.fact593 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1130 : ¬(T1Space (sp27)) :=
  propLogic71 _ _ _ Shared02.fact597 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1131 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact578 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1132 : ¬(T2Space (sp27)) :=
  propLogic71 _ _ _ Shared02.fact599 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1133 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact570 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1134 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact600 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1135 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1136 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1137 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1138 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1139 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1140 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact384 Shared02.fact566 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1141 : ¬(CompactSpace (sp27)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1142 : LocallyCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact382 Shared02.fact579 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1143 : PrespectralSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact383 Shared02.fact561 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1144 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact555 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1145 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1146 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic71 _ _ _ Shared02.fact601 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1147 : ¬(Finite (sp27)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1148 : ¬(Countable (sp27)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1149 : FirstCountableTopology (sp27) :=
  propLogic72 _ _ _ Shared02.fact390 Shared02.fact576 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1150 : ¬(SecondCountableTopology (sp27)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1151 : BaireSpace (sp27) :=
  propLogic72 _ _ _ Shared02.fact374 Shared02.fact552 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1152 : T0Space (sp27) :=
  propLogic72 _ _ _ Shared02.fact395 Shared02.fact595 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1153 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic20 _ _ fact267 («conditional_rule.closed-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1154 : Nonempty (sp63) := by
  have h2344 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h2344
  have h2345 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2345
  have h2343 : Nonempty (sp63) := inferInstance
  exact h2343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1155 : Nonempty (sp21) := by
  have h2346 : Nonempty (sp63) := condition1154
  let : Nonempty (sp63) := h2346
  have h2342 : Nonempty (sp21) := inferInstance
  exact h2342
private theorem fact1156 : ¬(T1Space (sp5)) :=
  have _h2347 : Nonempty (sp21) := condition1155
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact1157 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2350 : Nonempty (sp21) := condition1155
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact1158 : ¬(T2Space (sp5)) :=
  have _h2353 : Nonempty (sp21) := condition1155
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact1159 : TopologyByExample.DSpace (sp5) :=
  propLogic6 _ _ fact271 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1160 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic20 _ _ fact272 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1161 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic20 _ _ fact273 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1162 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic19 _ _ fact274 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1163 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic29 _ _ _ fact275 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1164 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic20 _ _ fact276 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1165 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic20 _ _ fact277 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1166 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic6 _ _ fact278 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1167 : ¬(CompactSpace (sp5)) :=
  propLogic20 _ _ fact279 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1168 : LocallyCompactSpace (sp5) :=
  propLogic6 _ _ fact280 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1169 : PrespectralSpace (sp5) :=
  propLogic6 _ _ fact281 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1170 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic20 _ _ fact282 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1171 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic20 _ _ fact283 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1172 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2382 : Nonempty (sp21) := condition1155
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact1173 : ¬(Finite (sp5)) :=
  propLogic20 _ _ fact285 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1174 : ¬(Countable (sp5)) :=
  propLogic20 _ _ fact289 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1175 : FirstCountableTopology (sp5) :=
  propLogic6 _ _ fact291 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1176 : ¬(SecondCountableTopology (sp5)) :=
  propLogic20 _ _ fact293 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1177 : BaireSpace (sp5) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1178 : T0Space (sp5) :=
  propLogic6 _ _ fact295 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1179 : TopologyByExample.TDSpace (sp25) :=
  propLogic6 _ _ fact321 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1180 : Nonempty (sp51) := by
  have h2400 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h2400
  have h2399 : Nonempty (sp51) := inferInstance
  exact h2399
private theorem fact1181 : ¬(T1Space (sp25)) :=
  have _h2401 : Nonempty (sp51) := condition1180
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1182 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2404 : Nonempty (sp51) := condition1180
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1183 : ¬(T2Space (sp25)) :=
  have _h2407 : Nonempty (sp51) := condition1180
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1184 : TopologyByExample.DSpace (sp25) :=
  propLogic6 _ _ fact325 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1185 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic20 _ _ fact326 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1186 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic20 _ _ fact327 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1187 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic19 _ _ fact328 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1188 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic29 _ _ _ fact329 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1189 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic20 _ _ fact330 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1190 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic20 _ _ fact331 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1191 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic6 _ _ fact332 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1192 : ¬(CompactSpace (sp25)) :=
  propLogic20 _ _ fact333 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1193 : LocallyCompactSpace (sp25) :=
  propLogic6 _ _ fact334 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1194 : PrespectralSpace (sp25) :=
  propLogic6 _ _ fact335 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1195 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic20 _ _ fact336 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1196 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ fact337 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1197 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2436 : Nonempty (sp51) := condition1180
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1198 : ¬(Finite (sp25)) :=
  propLogic20 _ _ fact339 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1199 : ¬(Countable (sp25)) :=
  propLogic20 _ _ fact340 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1200 : FirstCountableTopology (sp25) :=
  propLogic6 _ _ fact341 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1201 : ¬(SecondCountableTopology (sp25)) :=
  propLogic20 _ _ fact342 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1202 : BaireSpace (sp25) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1203 : T0Space (sp25) :=
  propLogic6 _ _ fact344 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1204 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic18 _ _ _ Shared03.fact741 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1205 : ¬(T1Space (sp44)) :=
  propLogic18 _ _ _ Shared03.fact744 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic18 _ _ _ Shared03.fact735 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1207 : ¬(T2Space (sp44)) :=
  propLogic18 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1208 : TopologyByExample.DSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact388 Shared03.fact731 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1209 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact396 Shared03.fact747 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1210 : TopologyByExample.SoberSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact394 Shared03.fact740 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1211 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic23 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1212 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1213 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1214 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1215 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact384 Shared03.fact729 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1216 : ¬(CompactSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1217 : LocallyCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact382 Shared03.fact736 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1218 : PrespectralSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact383 Shared03.fact728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1219 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic18 _ _ _ Shared03.fact726 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1220 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic23 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1221 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic18 _ _ _ Shared03.fact750 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1222 : ¬(Finite (sp44)) :=
  propLogic23 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1223 : ¬(Countable (sp44)) :=
  propLogic23 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1224 : FirstCountableTopology (sp44) :=
  propLogic24 _ _ _ Shared02.fact390 Shared03.fact733 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1225 : ¬(SecondCountableTopology (sp44)) :=
  propLogic23 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : BaireSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact374 Shared03.fact724 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : T0Space (sp44) :=
  propLogic24 _ _ _ Shared02.fact395 Shared03.fact742 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : TopologyByExample.TDSpace (sp62) :=
  propLogic10 _ _ _ Shared02.fact370 Shared03.fact567 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1229 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2502 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2502
private theorem fact1230 : ¬(T1Space (sp62)) :=
  have _h2501 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2503 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic18 _ _ _ Shared03.fact654 («conditional_rule.product-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1231 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2506 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2507 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic44 _ _ _ Shared01.fact440 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1232 : ¬(T2Space (sp62)) :=
  have _h2510 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2511 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic18 _ _ _ Shared01.fact447 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1233 : TopologyByExample.DSpace (sp62) :=
  propLogic10 _ _ _ Shared02.fact388 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1234 : TopologyByExample.SoberSpace (sp62) :=
  propLogic10 _ _ _ Shared02.fact394 Shared03.fact531 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1235 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic4 _ _ fact1234 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp62)))
private theorem fact1236 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h2520 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2521 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic23 _ _ _ Shared02.fact369 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1237 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h2524 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2525 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic60 _ _ _ _ _ Shared02.fact392 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1238 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h2528 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2529 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic23 _ _ _ Shared02.fact372 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1239 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h2532 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2533 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic23 _ _ _ Shared02.fact371 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1240 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic10 _ _ _ Shared02.fact384 Shared03.fact137 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1241 : ¬(CompactSpace (sp62)) :=
  have _h2538 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1242 : LocallyCompactSpace (sp62) :=
  propLogic10 _ _ _ Shared02.fact382 Shared03.fact136 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1243 : PrespectralSpace (sp62) :=
  propLogic10 _ _ _ Shared02.fact383 Shared03.fact542 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1244 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h2546 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2547 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic69 _ _ _ _ _ Shared03.fact114 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1245 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h2550 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2551 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic18 _ _ _ Shared03.fact646 («conditional_rule.product-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1246 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2554 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2555 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic18 _ _ _ Shared01.fact450 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1247 : ¬(Finite (sp62)) :=
  have _h2558 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2559 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic18 _ _ _ Shared01.fact438 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1248 : ¬(Countable (sp62)) :=
  have _h2562 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2563 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic23 _ _ _ Shared02.fact387 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1249 : FirstCountableTopology (sp62) :=
  propLogic10 _ _ _ Shared02.fact390 Shared03.fact554 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1250 : ¬(SecondCountableTopology (sp62)) :=
  have _h2568 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic26 _ _ Shared02.fact393 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1251 : BaireSpace (sp62) :=
  have _h2571 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2572 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1229
  propLogic59 _ _ _ _ _ _ _ Shared02.fact374 Shared03.fact136 Shared03.fact532 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1252 : T0Space (sp62) :=
  propLogic10 _ _ _ Shared02.fact395 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1253 : TopologyByExample.TDSpace (sp63) :=
  propLogic10 _ _ _ Shared02.fact370 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : T1Space (sp63) :=
  propLogic10 _ _ _ Shared02.fact365 Shared03.fact338 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2581 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2582 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic44 _ _ _ Shared03.fact616 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1256 : ¬(T2Space (sp63)) :=
  have _h2585 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2586 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic18 _ _ _ Shared03.fact620 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1257 : TopologyByExample.SoberSpace (sp63) :=
  propLogic10 _ _ _ Shared02.fact394 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1258 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic4 _ _ fact1257 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact1259 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2593 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2594 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic18 _ _ _ Shared03.fact341 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1260 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2597 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2598 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic46 _ _ _ _ _ Shared03.fact383 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1261 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2601 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2602 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic18 _ _ _ Shared03.fact339 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1262 : ¬(Finite (sp63)) :=
  have _h2605 : Nonempty TopologyByExample.OmegaOne := condition286
  have _h2606 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition287
  propLogic18 _ _ _ Shared03.fact369 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1263 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic71 _ _ _ Shared03.fact602 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1264 : ¬(T1Space (sp31)) :=
  propLogic71 _ _ _ Shared03.fact604 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1265 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic71 _ _ _ Shared03.fact597 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1266 : ¬(T2Space (sp31)) :=
  propLogic71 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1267 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic71 _ _ _ Shared03.fact594 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1268 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic71 _ _ _ Shared03.fact606 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1269 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic71 _ _ _ Shared03.fact601 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic70 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic70 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic70 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic70 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact384 Shared03.fact592 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : ¬(CompactSpace (sp31)) :=
  propLogic70 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : LocallyCompactSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact382 Shared03.fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : PrespectralSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact383 Shared03.fact591 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact376 Shared03.fact589 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic70 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic71 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(Finite (sp31)) :=
  propLogic70 _ _ _ Shared02.fact389 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : ¬(Countable (sp31)) :=
  propLogic70 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : FirstCountableTopology (sp31) :=
  propLogic72 _ _ _ Shared02.fact390 Shared03.fact596 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(SecondCountableTopology (sp31)) :=
  propLogic70 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : BaireSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact374 Shared03.fact586 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : T0Space (sp31) :=
  propLogic72 _ _ _ Shared02.fact395 Shared03.fact603 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : TopologyByExample.TDSpace (sp60) :=
  propLogic24 _ _ _ Shared02.fact370 Shared03.fact236 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1288 : ¬(T1Space (sp60)) :=
  propLogic18 _ _ _ Shared03.fact237 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1289 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic18 _ _ _ Shared03.fact234 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1290 : ¬(T2Space (sp60)) :=
  propLogic18 _ _ _ Shared03.fact238 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1291 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic18 _ _ _ Shared03.fact228 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1292 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic18 _ _ _ Shared03.fact233 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1293 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic18 _ _ _ Shared03.fact235 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic23 _ _ _ Shared02.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic18 _ _ _ Shared03.fact229 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic23 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic23 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1298 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic24 _ _ _ Shared02.fact384 Shared03.fact226 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1299 : ¬(CompactSpace (sp60)) :=
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1300 : LocallyCompactSpace (sp60) :=
  propLogic24 _ _ _ Shared02.fact382 Shared03.fact225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1301 : PrespectralSpace (sp60) :=
  propLogic24 _ _ _ Shared02.fact383 Shared03.fact217 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1302 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic24 _ _ _ Shared02.fact376 Shared03.fact215 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic23 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic18 _ _ _ Shared03.fact239 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1305 : ¬(Finite (sp60)) :=
  propLogic18 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1306 : ¬(Countable (sp60)) :=
  propLogic18 _ _ _ Shared03.fact227 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1307 : FirstCountableTopology (sp60) :=
  propLogic24 _ _ _ Shared02.fact390 Shared03.fact231 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1308 : ¬(SecondCountableTopology (sp60)) :=
  propLogic18 _ _ _ Shared03.fact222 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1309 : BaireSpace (sp60) :=
  propLogic24 _ _ _ Shared02.fact374 Shared03.fact212 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1310 : T0Space (sp60) :=
  propLogic24 _ _ _ Shared02.fact395 Shared03.fact232 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1311 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic20 _ _ fact418 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1312 : Nonempty (sp53) := by
  have h2708 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h2708
  have h2707 : Nonempty (sp53) := inferInstance
  exact h2707
private theorem fact1313 : ¬(T1Space (sp26)) :=
  have _h2709 : Nonempty (sp53) := condition1312
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2712 : Nonempty (sp53) := condition1312
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1315 : ¬(T2Space (sp26)) :=
  have _h2715 : Nonempty (sp53) := condition1312
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1316 : TopologyByExample.DSpace (sp26) :=
  propLogic6 _ _ fact422 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1317 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic20 _ _ fact423 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic20 _ _ fact424 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic19 _ _ fact425 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic29 _ _ _ fact426 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic20 _ _ fact427 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic20 _ _ fact428 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1323 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic6 _ _ fact429 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1324 : ¬(CompactSpace (sp26)) :=
  propLogic20 _ _ fact430 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1325 : LocallyCompactSpace (sp26) :=
  propLogic6 _ _ fact431 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1326 : PrespectralSpace (sp26) :=
  propLogic6 _ _ fact432 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1327 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic6 _ _ fact433 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic20 _ _ fact434 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2744 : Nonempty (sp53) := condition1312
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1330 : ¬(Finite (sp26)) :=
  propLogic20 _ _ fact436 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1331 : ¬(Countable (sp26)) :=
  propLogic20 _ _ fact437 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1332 : FirstCountableTopology (sp26) :=
  propLogic6 _ _ fact438 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1333 : ¬(SecondCountableTopology (sp26)) :=
  propLogic20 _ _ fact439 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1334 : BaireSpace (sp26) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1335 : T0Space (sp26) :=
  propLogic6 _ _ fact441 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1336 : TopologyByExample.TDSpace (sp56) :=
  propLogic6 _ _ fact466 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1337 : Nonempty (sp69) := by
  have h2762 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h2762
  have h2761 : Nonempty (sp69) := inferInstance
  exact h2761
private theorem fact1338 : ¬(T1Space (sp56)) :=
  have _h2763 : Nonempty (sp69) := condition1337
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2766 : Nonempty (sp69) := condition1337
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1340 : ¬(T2Space (sp56)) :=
  have _h2769 : Nonempty (sp69) := condition1337
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1341 : TopologyByExample.DSpace (sp56) :=
  propLogic6 _ _ fact470 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1342 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic20 _ _ fact471 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1343 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic20 _ _ fact472 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic19 _ _ fact473 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic29 _ _ _ fact474 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic20 _ _ fact475 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic20 _ _ fact476 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1348 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic6 _ _ fact477 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1349 : ¬(CompactSpace (sp56)) :=
  propLogic20 _ _ fact478 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1350 : LocallyCompactSpace (sp56) :=
  propLogic6 _ _ fact479 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1351 : PrespectralSpace (sp56) :=
  propLogic6 _ _ fact480 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1352 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic6 _ _ fact481 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic20 _ _ fact482 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2798 : Nonempty (sp69) := condition1337
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1355 : ¬(Finite (sp56)) :=
  propLogic20 _ _ fact484 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1356 : ¬(Countable (sp56)) :=
  propLogic20 _ _ fact485 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1357 : FirstCountableTopology (sp56) :=
  propLogic6 _ _ fact486 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1358 : ¬(SecondCountableTopology (sp56)) :=
  propLogic20 _ _ fact487 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1359 : BaireSpace (sp56) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1360 : T0Space (sp56) :=
  propLogic6 _ _ fact489 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1361 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic18 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1362 : ¬(T1Space (sp65)) :=
  propLogic18 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic18 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1364 : ¬(T2Space (sp65)) :=
  propLogic18 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1365 : TopologyByExample.DSpace (sp65) :=
  propLogic24 _ _ _ Shared02.fact388 Shared03.fact500 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1366 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic24 _ _ _ Shared02.fact396 Shared03.fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1367 : TopologyByExample.SoberSpace (sp65) :=
  propLogic24 _ _ _ Shared02.fact394 Shared03.fact501 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1368 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic18 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1369 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic23 _ _ _ Shared02.fact392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1370 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic23 _ _ _ Shared02.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1371 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic23 _ _ _ Shared02.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1372 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic24 _ _ _ Shared02.fact384 Shared03.fact131 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1373 : ¬(CompactSpace (sp65)) :=
  propLogic23 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1374 : LocallyCompactSpace (sp65) :=
  propLogic24 _ _ _ Shared02.fact382 Shared03.fact130 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1375 : PrespectralSpace (sp65) :=
  propLogic24 _ _ _ Shared02.fact383 Shared03.fact510 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1376 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic24 _ _ _ Shared02.fact376 Shared02.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1377 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic23 _ _ _ Shared02.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1378 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic18 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : ¬(Finite (sp65)) :=
  propLogic18 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1380 : ¬(Countable (sp65)) :=
  propLogic23 _ _ _ Shared02.fact387 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1381 : FirstCountableTopology (sp65) :=
  propLogic24 _ _ _ Shared02.fact390 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1382 : ¬(SecondCountableTopology (sp65)) :=
  propLogic23 _ _ _ Shared02.fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1383 : BaireSpace (sp65) :=
  propLogic24 _ _ _ Shared02.fact374 Shared00.fact288 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1384 : T0Space (sp65) :=
  propLogic24 _ _ _ Shared02.fact395 Shared03.fact98 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1385 : TopologyByExample.TDSpace (sp34) :=
  propLogic6 _ _ fact1287 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1386 : Nonempty (sp60) := by
  have h2864 : Nonempty TopologyByExample.OmegaOne := condition286
  let : Nonempty TopologyByExample.OmegaOne := h2864
  have h2863 : Nonempty (sp60) := inferInstance
  exact h2863
private theorem fact1387 : ¬(T1Space (sp34)) :=
  have _h2865 : Nonempty (sp60) := condition1386
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h2868 : Nonempty (sp60) := condition1386
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact1389 : ¬(T2Space (sp34)) :=
  have _h2871 : Nonempty (sp60) := condition1386
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact1390 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic20 _ _ fact1291 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact1391 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic20 _ _ fact1292 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact1392 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic20 _ _ fact1293 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact1393 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic20 _ _ fact1294 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact1394 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic20 _ _ fact1295 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact1395 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic20 _ _ fact1296 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact1396 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic20 _ _ fact1297 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact1397 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic6 _ _ fact1298 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact1398 : CompactSpace (sp34) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact1399 : LocallyCompactSpace (sp34) :=
  propLogic6 _ _ fact1300 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact1400 : PrespectralSpace (sp34) :=
  propLogic6 _ _ fact1301 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact1401 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic6 _ _ fact1302 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact1402 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic20 _ _ fact1303 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact1403 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h2900 : Nonempty (sp60) := condition1386
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1404 : ¬(Finite (sp34)) :=
  propLogic20 _ _ fact1305 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact1405 : ¬(Countable (sp34)) :=
  propLogic20 _ _ fact1306 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact1406 : FirstCountableTopology (sp34) :=
  propLogic6 _ _ fact1307 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact1407 : ¬(SecondCountableTopology (sp34)) :=
  propLogic20 _ _ fact1308 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact1408 : BaireSpace (sp34) :=
  propLogic6 _ _ fact1309 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact1409 : T0Space (sp34) :=
  propLogic6 _ _ fact1310 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact1410 : TopologyByExample.TDSpace (sp68) :=
  propLogic6 _ _ Shared02.fact370 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OmegaOne)))
private theorem fact1411 : ¬(T1Space (sp68)) :=
  have _h2917 : Nonempty TopologyByExample.OmegaOne := condition286
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact1412 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h2920 : Nonempty TopologyByExample.OmegaOne := condition286
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1413 : ¬(T2Space (sp68)) :=
  have _h2923 : Nonempty TopologyByExample.OmegaOne := condition286
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact1414 : TopologyByExample.DSpace (sp68) :=
  propLogic6 _ _ Shared02.fact388 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1415 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic6 _ _ Shared02.fact396 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact1416 : TopologyByExample.SoberSpace (sp68) :=
  propLogic6 _ _ Shared02.fact394 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact1417 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic20 _ _ Shared02.fact369 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OmegaOne)))
private theorem fact1418 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic20 _ _ Shared02.fact392 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact1419 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic20 _ _ Shared02.fact372 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1420 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic20 _ _ Shared02.fact371 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1421 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic6 _ _ Shared02.fact384 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1422 : CompactSpace (sp68) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1423 : LocallyCompactSpace (sp68) :=
  propLogic6 _ _ Shared02.fact382 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1424 : PrespectralSpace (sp68) :=
  propLogic6 _ _ Shared02.fact383 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact1425 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic6 _ _ Shared02.fact376 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact1426 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic20 _ _ Shared02.fact391 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact1427 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h2952 : Nonempty TopologyByExample.OmegaOne := condition286
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact1428 : ¬(Finite (sp68)) :=
  propLogic20 _ _ Shared02.fact389 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1429 : ¬(Countable (sp68)) :=
  propLogic20 _ _ Shared02.fact387 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1430 : FirstCountableTopology (sp68) :=
  propLogic6 _ _ Shared02.fact390 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1431 : ¬(SecondCountableTopology (sp68)) :=
  propLogic20 _ _ Shared02.fact393 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1432 : BaireSpace (sp68) :=
  propLogic6 _ _ Shared02.fact374 («conditional_rule.open-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact1433 : T0Space (sp68) :=
  propLogic6 _ _ Shared02.fact395 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact1434 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic20 _ _ fact540 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1435 : ¬(T1Space (sp19)) :=
  have _h2969 : Nonempty (sp45) := condition566
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1436 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2972 : Nonempty (sp45) := condition566
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1437 : ¬(T2Space (sp19)) :=
  have _h2975 : Nonempty (sp45) := condition566
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1438 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic20 _ _ fact544 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1439 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic20 _ _ fact545 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1440 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic20 _ _ fact546 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1441 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic19 _ _ fact547 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1442 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic29 _ _ _ fact548 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1443 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic20 _ _ fact549 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1444 : TopologyByExample.CSpace (sp19) :=
  propLogic6 _ _ fact550 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1445 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic6 _ _ fact551 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1446 : ¬(CompactSpace (sp19)) :=
  propLogic20 _ _ fact552 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1447 : LocallyCompactSpace (sp19) :=
  propLogic6 _ _ fact553 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1448 : ¬(PrespectralSpace (sp19)) :=
  propLogic20 _ _ fact554 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1449 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic6 _ _ fact555 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1450 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic20 _ _ fact556 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1451 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3004 : Nonempty (sp45) := condition566
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1452 : ¬(Finite (sp19)) :=
  propLogic20 _ _ fact558 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1453 : ¬(Countable (sp19)) :=
  propLogic20 _ _ fact559 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1454 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact560 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1455 : SecondCountableTopology (sp19) :=
  propLogic6 _ _ fact561 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1456 : BaireSpace (sp19) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1457 : T0Space (sp19) :=
  propLogic6 _ _ fact563 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1458 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic23 _ _ _ Shared02.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1459 : ¬(T1Space (sp36)) :=
  propLogic18 _ _ _ Shared02.fact359 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1460 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic18 _ _ _ Shared02.fact351 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1461 : ¬(T2Space (sp36)) :=
  propLogic18 _ _ _ Shared02.fact360 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1462 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic18 _ _ _ Shared02.fact348 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1463 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic18 _ _ _ Shared02.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1464 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic18 _ _ _ Shared02.fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1465 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic23 _ _ _ Shared02.fact721 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1466 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic18 _ _ _ Shared02.fact354 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1467 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic23 _ _ _ Shared02.fact726 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1468 : TopologyByExample.CSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1175 Shared02.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1469 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared02.fact748 Shared02.fact346 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1470 : CompactSpace (sp36) :=
  propLogic24 _ _ _ Shared02.fact743 Shared02.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1471 : LocallyCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1176 Shared02.fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1472 : ¬(PrespectralSpace (sp36)) :=
  propLogic23 _ _ _ Shared02.fact725 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1473 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact942 Shared02.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1474 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic23 _ _ _ Shared00.fact1191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1475 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic18 _ _ _ Shared02.fact362 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1476 : ¬(Finite (sp36)) :=
  propLogic18 _ _ _ Shared02.fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1477 : ¬(Countable (sp36)) :=
  propLogic23 _ _ _ Shared02.fact720 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1478 : FirstCountableTopology (sp36) :=
  propLogic24 _ _ _ Shared03.fact1191 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1479 : SecondCountableTopology (sp36) :=
  propLogic24 _ _ _ Shared03.fact1190 Shared02.fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1480 : BaireSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact930 Shared02.fact341 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1481 : T0Space (sp36) :=
  propLogic24 _ _ _ Shared03.fact1208 Shared02.fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1482 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic23 _ _ _ Shared02.fact896 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1483 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic18 _ _ _ fact1482 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1484 : ¬(T1Space (sp10)) :=
  propLogic23 _ _ _ Shared03.fact263 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1485 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact253 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1486 : ¬(T2Space (sp10)) :=
  propLogic23 _ _ _ Shared03.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1487 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic18 _ _ _ Shared02.fact348 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1488 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic18 _ _ _ fact1487 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1489 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic18 _ _ _ Shared02.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1490 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic18 _ _ _ fact1489 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1491 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic18 _ _ _ Shared02.fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1492 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic18 _ _ _ fact1491 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1493 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic23 _ _ _ Shared02.fact863 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1494 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic18 _ _ _ fact1493 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1495 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic18 _ _ _ Shared02.fact354 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1496 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic18 _ _ _ fact1495 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1497 : TopologyByExample.BSpace (sp40) :=
  propLogic24 _ _ _ Shared02.fact866 Shared02.fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1498 : TopologyByExample.BSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact240 fact1497 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1499 : TopologyByExample.CSpace (sp40) :=
  propLogic24 _ _ _ Shared02.fact869 Shared02.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1500 : TopologyByExample.CSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact243 fact1499 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1501 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared02.fact878 Shared02.fact346 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1502 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact134 fact1501 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1503 : ¬(CompactSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1504 : LocallyCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared02.fact877 Shared02.fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1505 : LocallyCompactSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact133 fact1504 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1506 : PrespectralSpace (sp40) :=
  propLogic24 _ _ _ Shared02.fact875 Shared02.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1507 : PrespectralSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact245 fact1506 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1508 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic24 _ _ _ Shared02.fact871 Shared02.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1509 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact244 fact1508 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1510 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact175 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1511 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact252 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1512 : ¬(Finite (sp10)) :=
  propLogic23 _ _ _ Shared03.fact248 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1513 : ¬(Countable (sp40)) :=
  propLogic23 _ _ _ Shared02.fact862 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1514 : ¬(Countable (sp10)) :=
  propLogic18 _ _ _ fact1513 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1515 : FirstCountableTopology (sp40) :=
  propLogic24 _ _ _ Shared02.fact884 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1516 : FirstCountableTopology (sp10) :=
  propLogic24 _ _ _ Shared03.fact249 fact1515 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1517 : SecondCountableTopology (sp40) :=
  propLogic24 _ _ _ Shared02.fact861 Shared02.fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1518 : SecondCountableTopology (sp10) :=
  propLogic24 _ _ _ Shared03.fact258 fact1517 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1519 : BaireSpace (sp40) :=
  propLogic24 _ _ _ Shared00.fact445 Shared02.fact341 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1520 : BaireSpace (sp10) :=
  propLogic24 _ _ _ Shared03.fact241 fact1519 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1521 : T0Space (sp40) :=
  propLogic24 _ _ _ Shared02.fact860 Shared02.fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1522 : T0Space (sp10) :=
  propLogic24 _ _ _ Shared03.fact195 fact1521 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1523 : ¬(T1Space (sp40)) :=
  propLogic18 _ _ _ Shared02.fact359 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1524 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic18 _ _ _ Shared02.fact351 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1525 : ¬(T2Space (sp40)) :=
  propLogic18 _ _ _ Shared02.fact360 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1526 : CompactSpace (sp40) :=
  propLogic24 _ _ _ Shared00.fact447 Shared02.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1527 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic23 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1528 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic18 _ _ _ Shared02.fact362 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1529 : ¬(Finite (sp40)) :=
  propLogic18 _ _ _ Shared02.fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1530 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic20 _ _ fact653 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1531 : Nonempty (CofiniteTopology ℕ) := by
  have h3168 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3168
  have h3167 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3168
    exact (inferInstance))
  exact h3167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1532 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3170 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1533 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3169 : Nonempty (CofiniteTopology ℕ) := condition1531
  let : Nonempty (CofiniteTopology ℕ) := h3169
  have h3171 : Nonempty TopologyByExample.NatTopScottSpace := condition1532
  let : Nonempty TopologyByExample.NatTopScottSpace := h3171
  have h3166 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1534 : Nonempty (sp8) := by
  have h3172 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1533
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3172
  have h3165 : Nonempty (sp8) := inferInstance
  exact h3165
private theorem fact1535 : ¬(T1Space (sp1)) :=
  have _h3173 : Nonempty (sp8) := condition1534
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1536 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3176 : Nonempty (sp8) := condition1534
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1537 : ¬(T2Space (sp1)) :=
  have _h3179 : Nonempty (sp8) := condition1534
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1538 : TopologyByExample.DSpace (sp1) :=
  propLogic6 _ _ fact657 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1539 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic20 _ _ fact658 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1540 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic20 _ _ fact659 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1541 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic19 _ _ fact660 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1542 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic29 _ _ _ fact661 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1543 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic20 _ _ fact662 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1544 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic20 _ _ fact663 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1545 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic6 _ _ fact664 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1546 : ¬(CompactSpace (sp1)) :=
  propLogic20 _ _ fact665 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1547 : LocallyCompactSpace (sp1) :=
  propLogic6 _ _ fact666 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1548 : PrespectralSpace (sp1) :=
  propLogic6 _ _ fact667 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1549 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic20 _ _ fact668 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1550 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic20 _ _ fact669 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1551 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3208 : Nonempty (sp8) := condition1534
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1552 : ¬(Finite (sp1)) :=
  propLogic20 _ _ fact671 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1553 : Countable (sp1) :=
  propLogic6 _ _ fact672 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1554 : FirstCountableTopology (sp1) :=
  propLogic6 _ _ fact673 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1555 : SecondCountableTopology (sp1) :=
  propLogic6 _ _ fact674 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1556 : BaireSpace (sp1) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1557 : T0Space (sp1) :=
  propLogic6 _ _ fact676 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1558 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic70 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1559 : ¬(T1Space (sp30)) :=
  propLogic70 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1560 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic70 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1561 : ¬(T2Space (sp30)) :=
  propLogic70 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1562 : TopologyByExample.DSpace (sp30) :=
  propLogic72 _ _ _ Shared03.fact500 Shared02.fact1024 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1563 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic72 _ _ _ Shared03.fact502 Shared01.fact740 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1564 : TopologyByExample.SoberSpace (sp30) :=
  propLogic72 _ _ _ Shared03.fact501 Shared01.fact725 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1565 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic70 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1566 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic72 _ _ _ Shared02.fact925 Shared02.fact1025 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1567 : TopologyByExample.BSpace (sp30) :=
  propLogic72 _ _ _ Shared03.fact128 Shared01.fact687 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1568 : TopologyByExample.CSpace (sp30) :=
  propLogic72 _ _ _ Shared03.fact129 Shared02.fact1022 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1569 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic72 _ _ _ Shared03.fact131 Shared03.fact138 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1570 : ¬(CompactSpace (sp30)) :=
  propLogic71 _ _ _ Shared03.fact124 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1571 : LocallyCompactSpace (sp30) :=
  propLogic72 _ _ _ Shared03.fact130 Shared03.fact170 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1572 : PrespectralSpace (sp30) :=
  propLogic72 _ _ _ Shared03.fact510 Shared02.fact1001 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1573 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic71 _ _ _ Shared03.fact117 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1574 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic71 _ _ _ Shared03.fact176 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1575 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic70 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1576 : ¬(Finite (sp30)) :=
  propLogic70 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1577 : Countable (sp30) :=
  propLogic72 _ _ _ Shared03.fact146 Shared03.fact149 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1578 : FirstCountableTopology (sp30) :=
  propLogic72 _ _ _ Shared03.fact516 Shared02.fact1015 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1579 : SecondCountableTopology (sp30) :=
  propLogic72 _ _ _ Shared03.fact515 Shared02.fact1029 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1580 : BaireSpace (sp30) :=
  propLogic72 _ _ _ Shared00.fact288 Shared02.fact994 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1581 : T0Space (sp30) :=
  propLogic72 _ _ _ Shared03.fact98 Shared03.fact197 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1582 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic20 _ _ fact749 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1583 : Nonempty (sp37) := by
  have h3274 : Nonempty TopologyByExample.NatTopScottSpace := condition1532
  let : Nonempty TopologyByExample.NatTopScottSpace := h3274
  have h3273 : Nonempty (sp37) := inferInstance
  exact h3273
private theorem fact1584 : ¬(T1Space (sp12)) :=
  have _h3275 : Nonempty (sp37) := condition1583
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1585 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3278 : Nonempty (sp37) := condition1583
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1586 : ¬(T2Space (sp12)) :=
  have _h3281 : Nonempty (sp37) := condition1583
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1587 : TopologyByExample.DSpace (sp12) :=
  propLogic6 _ _ fact753 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1588 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic20 _ _ fact754 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1589 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic20 _ _ fact755 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1590 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic19 _ _ fact756 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1591 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic29 _ _ _ fact757 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1592 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic20 _ _ fact758 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1593 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic20 _ _ fact759 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1594 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic6 _ _ fact760 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1595 : CompactSpace (sp12) :=
  propLogic6 _ _ fact761 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1596 : LocallyCompactSpace (sp12) :=
  propLogic6 _ _ fact762 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1597 : PrespectralSpace (sp12) :=
  propLogic6 _ _ fact763 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1598 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic20 _ _ fact764 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1599 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic20 _ _ fact765 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1600 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3310 : Nonempty (sp37) := condition1583
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1601 : ¬(Finite (sp12)) :=
  propLogic20 _ _ fact767 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1602 : Countable (sp12) :=
  propLogic6 _ _ fact768 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1603 : FirstCountableTopology (sp12) :=
  propLogic6 _ _ fact769 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1604 : SecondCountableTopology (sp12) :=
  propLogic6 _ _ fact770 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1605 : BaireSpace (sp12) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1606 : T0Space (sp12) :=
  propLogic6 _ _ fact772 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1607 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic70 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1608 : ¬(T1Space (sp13)) :=
  propLogic70 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1609 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic70 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1610 : ¬(T2Space (sp13)) :=
  propLogic70 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1611 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact348 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1612 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic71 _ _ _ fact1611 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1613 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1614 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic71 _ _ _ fact1613 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1615 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1616 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic71 _ _ _ fact1615 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1617 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic70 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1618 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic18 _ _ _ Shared02.fact354 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1619 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic71 _ _ _ fact1618 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1620 : TopologyByExample.BSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact240 Shared02.fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1621 : TopologyByExample.BSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact128 fact1620 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1622 : TopologyByExample.CSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact243 Shared02.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1623 : TopologyByExample.CSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact129 fact1622 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1624 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact134 Shared02.fact346 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1625 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact131 fact1624 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1626 : ¬(CompactSpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1627 : ¬(CompactSpace (sp13)) :=
  propLogic71 _ _ _ fact1626 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1628 : LocallyCompactSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact133 Shared02.fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1629 : LocallyCompactSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact130 fact1628 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1630 : PrespectralSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact245 Shared02.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1631 : PrespectralSpace (sp13) :=
  propLogic72 _ _ _ Shared03.fact510 fact1630 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact244 Shared02.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1633 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic72 _ _ _ Shared02.fact61 fact1632 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1634 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact175 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1635 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic71 _ _ _ fact1634 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1636 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic70 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1637 : ¬(Finite (sp13)) :=
  propLogic70 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1638 : Countable (sp46) :=
  propLogic24 _ _ _ Shared03.fact147 Shared02.fact347 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1639 : Countable (sp13) :=
  propLogic72 _ _ _ Shared03.fact146 fact1638 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1640 : FirstCountableTopology (sp46) :=
  propLogic24 _ _ _ Shared03.fact249 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1641 : FirstCountableTopology (sp13) :=
  propLogic72 _ _ _ Shared03.fact516 fact1640 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1642 : SecondCountableTopology (sp46) :=
  propLogic24 _ _ _ Shared03.fact258 Shared02.fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1643 : SecondCountableTopology (sp13) :=
  propLogic72 _ _ _ Shared03.fact515 fact1642 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1644 : BaireSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact241 Shared02.fact341 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1645 : BaireSpace (sp13) :=
  propLogic72 _ _ _ Shared00.fact288 fact1644 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1646 : T0Space (sp46) :=
  propLogic24 _ _ _ Shared03.fact195 Shared02.fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1647 : T0Space (sp13) :=
  propLogic72 _ _ _ Shared03.fact98 fact1646 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1648 : TopologyByExample.TDSpace (sp46) :=
  propLogic24 _ _ _ Shared03.fact261 Shared02.fact357 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1649 : ¬(T1Space (sp46)) :=
  propLogic23 _ _ _ Shared03.fact263 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1650 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact253 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1651 : ¬(T2Space (sp46)) :=
  propLogic23 _ _ _ Shared03.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1652 : AlexandrovDiscrete (sp46) :=
  propLogic24 _ _ _ Shared03.fact132 Shared02.fact339 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1653 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact252 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1654 : ¬(Finite (sp46)) :=
  propLogic23 _ _ _ Shared03.fact248 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1655 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1656 : ¬(T1Space (sp42)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1657 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1658 : ¬(T2Space (sp42)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1659 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic18 _ _ _ Shared02.fact348 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1660 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic18 _ _ _ Shared02.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1661 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic18 _ _ _ Shared02.fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1662 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1663 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic18 _ _ _ Shared02.fact354 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1664 : TopologyByExample.BSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact128 Shared02.fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1665 : TopologyByExample.CSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact129 Shared02.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1666 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact131 Shared02.fact346 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1667 : CompactSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact508 Shared02.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1668 : LocallyCompactSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact130 Shared02.fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1669 : PrespectralSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact510 Shared02.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1670 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic24 _ _ _ Shared02.fact61 Shared02.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1671 : TopologicalSpace.NoetherianSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact507 Shared02.fact353 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1672 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1673 : ¬(Finite (sp42)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1674 : Countable (sp42) :=
  propLogic24 _ _ _ Shared03.fact146 Shared02.fact347 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1675 : FirstCountableTopology (sp42) :=
  propLogic24 _ _ _ Shared03.fact516 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1676 : SecondCountableTopology (sp42) :=
  propLogic24 _ _ _ Shared03.fact515 Shared02.fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1677 : BaireSpace (sp42) :=
  propLogic24 _ _ _ Shared00.fact288 Shared02.fact341 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private theorem fact1678 : T0Space (sp42) :=
  propLogic24 _ _ _ Shared03.fact98 Shared02.fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
-- 00000000000101100000000: sum(product(omega-one, cantor-two-origins), product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (26624 : Nat).testBit i.val) :=
  Core.mk_realises 26624 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_false fact12) (dec_true fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact23, realises43⟩
-- 00001000000101100000000: sum(product(cofinite-naturals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact24, fact25, fact26, fact27, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (26640 : Nat).testBit i.val) :=
  Core.mk_realises 26640 (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_true fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26640 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact48, realises45⟩
-- 10001000000101100000000: sum(omega-one, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (26641 : Nat).testBit i.val) :=
  Core.mk_realises 26641 (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact72, realises46⟩
-- 11001000000101100000000: sum(omega-one, product(almost-disjoint-noetherian-nat, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (26643 : Nat).testBit i.val) :=
  Core.mk_realises 26643 (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_true fact86) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26643 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact96, realises47⟩
-- 10000000000101110000000: sum(omega-one, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (59393 : Nat).testBit i.val) :=
  Core.mk_realises 59393 (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_true fact108) (dec_false fact109) (dec_true fact110) (dec_true fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59393 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact120, realises107⟩
-- 10001000000101110000000: sum(omega-one, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (59409 : Nat).testBit i.val) :=
  Core.mk_realises 59409 (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact144, realises109⟩
-- 11001000000101110000000: sum(omega-one, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (59411 : Nat).testBit i.val) :=
  Core.mk_realises 59411 (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59411 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact168, realises110⟩
-- 00000000000000010001000: sum(johnstone-dcpo, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (557056 : Nat).testBit i.val) :=
  Core.mk_realises 557056 (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact192, realises166⟩
-- 00000000000010010001000: open-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact193, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (561152 : Nat).testBit i.val) :=
  Core.mk_realises 561152 (dec_false fact193) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact218, realises182⟩
-- 00000000000101100000100: sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness243 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises243 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  Core.mk_realises 1075200 (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact242, realises243⟩
-- 10000000000101100000100: sum(omega-one, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness244 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises244 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1075201 : Nat).testBit i.val) :=
  Core.mk_realises 1075201 (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075201 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact266, realises244⟩
-- 00001000000101100000100: sum(product(omega-one, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness245 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact289, fact291, fact293, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises245 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1075216 : Nat).testBit i.val) :=
  Core.mk_realises 1075216 (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact289) (dec_true fact291) (dec_false fact293) (dec_false fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow245 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075216 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact295, realises245⟩
-- 10001000000101100000100: sum(omega-one, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness246 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises246 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  Core.mk_realises 1075217 (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_true fact309) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact320, realises246⟩
-- 11001000000101100000100: sum(omega-one, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness247 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises247 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1075219 : Nat).testBit i.val) :=
  Core.mk_realises 1075219 (dec_true fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_true fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow247 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075219 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact344, realises247⟩
-- 00000000000111100000100: open-extension(sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness253 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact345, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises253 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  Core.mk_realises 1079296 (dec_false fact345) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_true fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact369, realises253⟩
-- 00000000000101110000100: sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness295 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises295 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  Core.mk_realises 1107968 (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow295 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact393, realises295⟩
-- 10000000000101110000100: sum(omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness296 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises296 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  Core.mk_realises 1107969 (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_true fact407) (dec_true fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow296 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact417, realises296⟩
-- 00001000000101110000100: sum(omega-one, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness297 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises297 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  Core.mk_realises 1107984 (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_false fact430) (dec_true fact431) (dec_true fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow297 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact441, realises297⟩
-- 10001000000101110000100: sum(omega-one, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness298 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises298 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  Core.mk_realises 1107985 (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_true fact455) (dec_true fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow298 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact465, realises298⟩
-- 11001000000101110000100: sum(omega-one, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness299 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises299 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  Core.mk_realises 1107987 (dec_true fact466) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_false fact478) (dec_true fact479) (dec_true fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_true fact486) (dec_false fact487) (dec_false fact488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow299 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)), inferInstance, fact489, realises299⟩
-- 00000000000111110000100: open-extension(sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness305 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact490, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises305 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  Core.mk_realises 1112064 (dec_false fact490) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_false fact512) (dec_false fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow305 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact514, realises305⟩
-- 10000000000111110000100: open-extension(sum(omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness306 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact515, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises306 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  Core.mk_realises 1112065 (dec_true fact515) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_true fact528) (dec_true fact529) (dec_true fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow306 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact539, realises306⟩
-- 00000000001101010000110: sum(real-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness393 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises393 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  Core.mk_realises 3189760 (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_true fact550) (dec_true fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow393 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact563, realises393⟩
-- 00000000001111010000110: open-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness401 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact564, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises401 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  Core.mk_realises 3193856 (dec_false fact564) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_true fact577) (dec_true fact578) (dec_true fact579) (dec_false fact580) (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_true fact587) (dec_false fact588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow401 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact589, realises401⟩
-- 00000000011101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness409 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact590, fact591, fact592, fact593, fact595, fact597, fact599, fact600, fact602, fact604, fact606, fact608, fact609, fact611, fact613, fact615, fact616, fact617, fact618, fact619, fact621, fact623, fact625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises409 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  Core.mk_realises 3206656 (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact595) (dec_false fact597) (dec_false fact599) (dec_false fact600) (dec_false fact602) (dec_true fact604) (dec_true fact606) (dec_true fact608) (dec_false fact609) (dec_true fact611) (dec_true fact613) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact621) (dec_true fact623) (dec_false fact625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow409 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact627, realises409⟩
-- 00000000011111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness417 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises417 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  Core.mk_realises 3210752 (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_true fact641) (dec_true fact642) (dec_true fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_true fact649) (dec_true fact650) (dec_false fact651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow417 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact652, realises417⟩
-- 00001000000101100001110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness436 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises436 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  Core.mk_realises 3696656 (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_true fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_true fact673) (dec_true fact674) (dec_false fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow436 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact676, realises436⟩
-- 10001000000101100001110: sum(khalimsky-line, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness437 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises437 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  Core.mk_realises 3696657 (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow437 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact700, realises437⟩
-- 00000000111101100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness442 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact701, fact702, fact703, fact704, fact706, fact708, fact710, fact711, fact713, fact715, fact717, fact719, fact721, fact723, fact725, fact727, fact729, fact730, fact731, fact733, fact735, fact737, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises442 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  Core.mk_realises 3698432 (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact706) (dec_false fact708) (dec_false fact710) (dec_false fact711) (dec_true fact713) (dec_true fact715) (dec_true fact717) (dec_true fact719) (dec_false fact721) (dec_true fact723) (dec_true fact725) (dec_false fact727) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact733) (dec_true fact735) (dec_true fact737) (dec_false fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow442 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact741, realises442⟩
-- 10000001111101100001110: sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness443 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact742, fact743, fact744, fact745, fact705, fact707, fact709, fact746, fact712, fact714, fact716, fact718, fact720, fact722, fact724, fact726, fact728, fact747, fact748, fact732, fact734, fact736, fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises443 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  Core.mk_realises 3698561 (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact705) (dec_false fact707) (dec_false fact709) (dec_true fact746) (dec_true fact712) (dec_true fact714) (dec_true fact716) (dec_true fact718) (dec_false fact720) (dec_true fact722) (dec_true fact724) (dec_false fact726) (dec_false fact728) (dec_false fact747) (dec_false fact748) (dec_true fact732) (dec_true fact734) (dec_true fact736) (dec_false fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow443 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact740, realises443⟩
-- 00001000000111100001110: sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness446 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises446 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  Core.mk_realises 3700752 (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_false fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow446 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact772, realises446⟩
-- 10001000000111100001110: product(cofinite-naturals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness447 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared03.fact652, Shared03.fact655, Shared03.fact644, Shared03.fact657, Shared03.fact637, Shared03.fact658, Shared03.fact651, Shared03.fact627, Shared03.fact649, Shared03.fact630, Shared03.fact632, Shared03.fact635, Shared03.fact634, Shared03.fact645, fact310, Shared03.fact633, Shared03.fact647, Shared03.fact661, Shared03.fact641, Shared03.fact636, Shared03.fact642, Shared03.fact650, Shared03.fact631⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises447 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  Core.mk_realises 3700753 (dec_true Shared03.fact652) (dec_false Shared03.fact655) (dec_false Shared03.fact644) (dec_false Shared03.fact657) (dec_true Shared03.fact637) (dec_false Shared03.fact658) (dec_false Shared03.fact651) (dec_false Shared03.fact627) (dec_false Shared03.fact649) (dec_false Shared03.fact630) (dec_false Shared03.fact632) (dec_true Shared03.fact635) (dec_true Shared03.fact634) (dec_true Shared03.fact645) (dec_true fact310) (dec_false Shared03.fact633) (dec_false Shared03.fact647) (dec_false Shared03.fact661) (dec_false Shared03.fact641) (dec_true Shared03.fact636) (dec_true Shared03.fact642) (dec_true Shared03.fact650) (dec_false Shared03.fact631)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow447 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact653, realises447⟩
-- 00000000011101110001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness474 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact793, fact794, fact795, fact796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises474 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  Core.mk_realises 3730944 (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_true fact782) (dec_true fact783) (dec_true fact784) (dec_false fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_false fact796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow474 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact797, realises474⟩
-- 10000001011101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness475 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises475 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  Core.mk_realises 3731073 (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact807) (dec_false fact808) (dec_true fact809) (dec_true fact810) (dec_true fact811) (dec_false fact812) (dec_true fact813) (dec_true fact814) (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_true fact820) (dec_true fact821) (dec_false fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow475 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact823, realises475⟩
-- 00000000011111111001110: sum(nat-top-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness494 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact841, fact842, fact843, fact844, fact845, fact846, fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises494 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  Core.mk_realises 3800576 (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_true fact837) (dec_true fact838) (dec_true fact839) (dec_true fact841) (dec_false fact842) (dec_false fact843) (dec_true fact844) (dec_true fact845) (dec_true fact846) (dec_false fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow494 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact848, realises494⟩
-- 10000001011111111001110: sum(nat-upper-alexandrov, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness495 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact798, fact849, fact850, fact851, fact594, fact596, fact598, fact806, fact601, fact603, fact605, fact607, fact640, fact610, fact612, fact614, fact840, fact852, fact853, fact792, fact620, fact622, fact624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises495 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  Core.mk_realises 3800705 (dec_true fact798) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact594) (dec_false fact596) (dec_false fact598) (dec_true fact806) (dec_false fact601) (dec_true fact603) (dec_true fact605) (dec_true fact607) (dec_true fact640) (dec_true fact610) (dec_true fact612) (dec_true fact614) (dec_true fact840) (dec_false fact852) (dec_false fact853) (dec_true fact792) (dec_true fact620) (dec_true fact622) (dec_false fact624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow495 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact626, realises495⟩
-- 00001000000101100000001: sum(product(cofinite-reals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness554 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises554 : Core.studyRow (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  Core.mk_realises 4220944 (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow554 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact877, realises554⟩
-- 10001000000101100000001: sum(omega-one, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness555 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises555 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  Core.mk_realises 4220945 (dec_true fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_true fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow555 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact901, realises555⟩
-- 11001000000101100000001: sum(omega-one, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness556 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises556 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  Core.mk_realises 4220947 (dec_true fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_false fact914) (dec_true fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_true fact924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow556 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact925, realises556⟩
-- 10000000000101110000001: closed-extension(sum(omega-one, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness636 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact926, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises636 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  Core.mk_realises 4253697 (dec_true fact926) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_true fact940) (dec_true fact941) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow636 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact950, realises636⟩
-- 00001000000101110000001: sum(omega-one, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness637 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises637 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  Core.mk_realises 4253712 (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_true fact964) (dec_true fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow637 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact974, realises637⟩
-- 10001000000101110000001: sum(omega-one, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness638 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises638 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  Core.mk_realises 4253713 (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_false fact987) (dec_true fact988) (dec_true fact989) (dec_true fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow638 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact998, realises638⟩
-- 11001000000101110000001: sum(omega-one, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness639 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) := ⟨fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises639 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  Core.mk_realises 4253715 (dec_true fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_false fact1011) (dec_true fact1012) (dec_true fact1013) (dec_true fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow639 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1022, realises639⟩
-- 00001110000101110000001: sum(omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness640 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises640 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4253808 : Nat).testBit i.val) :=
  Core.mk_realises 4253808 (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_true fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_true fact1036) (dec_true fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow640 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1046, realises640⟩
-- 00000000000000010001001: closed-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness703 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises703 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  Core.mk_realises 4751360 (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow703 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1070, realises703⟩
-- 00000000000010010001001: closed-extension(open-extension(sum(johnstone-dcpo, nat-upper-closed-extension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness716 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact1071, fact1073, fact1075, fact1079, fact1072, fact1074, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1097, fact1098, fact1099, fact1095, fact1100, fact1101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises716 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  Core.mk_realises 4755456 (dec_false fact1071) (dec_false fact1073) (dec_false fact1075) (dec_false fact1079) (dec_false fact1072) (dec_false fact1074) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1095) (dec_false fact1100) (dec_true fact1101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow716 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))), inferInstance, fact1102, realises716⟩
-- 00000000000101100000101: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness780 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1113, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises780 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  Core.mk_realises 5269504 (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1113) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_true fact1118) (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_true fact1127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow780 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1128, realises780⟩
-- 10000000000101100000101: sum(omega-one, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness781 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises781 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  Core.mk_realises 5269505 (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_true fact1151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow781 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1152, realises781⟩
-- 00001000000101100000101: closed-extension(sum(product(omega-one, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness782 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1153, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises782 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  Core.mk_realises 5269520 (dec_false fact1153) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_false fact1167) (dec_true fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_true fact1177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow782 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1178, realises782⟩
-- 10001000000101100000101: closed-extension(sum(omega-one, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness783 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1179, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises783 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  Core.mk_realises 5269521 (dec_true fact1179) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_false fact1192) (dec_true fact1193) (dec_true fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_true fact1202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow783 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1203, realises783⟩
-- 00001110000101100000101: sum(omega-one, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness784 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises784 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  Core.mk_realises 5269616 (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_true fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_false fact1216) (dec_true fact1217) (dec_true fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_true fact1226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow784 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1227, realises784⟩
-- 10001110000101100000101: product(omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness785 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1228, fact1230, fact1231, fact1232, fact1233, fact1235, fact1234, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises785 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5269617 : Nat).testBit i.val) :=
  Core.mk_realises 5269617 (dec_true fact1228) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_true fact1235) (dec_true fact1234) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_true fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_true fact1251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow785 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269617 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1252, realises785⟩
-- 11001110000101100000101: product(omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness786 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1253, fact1254, fact1255, fact1256, fact28, fact1258, fact1257, fact1259, fact1260, fact1112, fact1114, Shared01.fact762, Shared01.fact750, Shared01.fact763, Shared01.fact760, Shared01.fact748, Shared01.fact764, fact1261, fact1262, fact288, fact290, fact292, Shared01.fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises786 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  Core.mk_realises 5269619 (dec_true fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact28) (dec_true fact1258) (dec_true fact1257) (dec_false fact1259) (dec_false fact1260) (dec_false fact1112) (dec_false fact1114) (dec_true Shared01.fact762) (dec_false Shared01.fact750) (dec_true Shared01.fact763) (dec_true Shared01.fact760) (dec_false Shared01.fact748) (dec_false Shared01.fact764) (dec_false fact1261) (dec_false fact1262) (dec_false fact288) (dec_true fact290) (dec_false fact292) (dec_true Shared01.fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow786 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact766, realises786⟩
-- 00000000000101110000101: sum(omega-one, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness849 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises849 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  Core.mk_realises 5302272 (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283) (dec_false fact1284) (dec_true fact1285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow849 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1286, realises849⟩
-- 10000000000101110000101: sum(omega-one, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness850 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises850 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  Core.mk_realises 5302273 (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_false fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_false fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow850 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1310, realises850⟩
-- 00001000000101110000101: closed-extension(sum(omega-one, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness851 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1311, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises851 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  Core.mk_realises 5302288 (dec_false fact1311) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_false fact1324) (dec_true fact1325) (dec_true fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_false fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow851 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1335, realises851⟩
-- 10001000000101110000101: closed-extension(sum(omega-one, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness852 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1336, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises852 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  Core.mk_realises 5302289 (dec_true fact1336) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_true fact1350) (dec_true fact1351) (dec_true fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow852 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1360, realises852⟩
-- 00001110000101110000101: sum(omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness853 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises853 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  Core.mk_realises 5302384 (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_true fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow853 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1384, realises853⟩
-- 10000000000111110000101: open-extension(sum(omega-one, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness864 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1385, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises864 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  Core.mk_realises 5306369 (dec_true fact1385) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_true fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow864 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1409, realises864⟩
-- 10001110000111110000101: open-extension(omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness868 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) := ⟨fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises868 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)) = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  Core.mk_realises 5306481 (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_true fact1432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow868 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)), inferInstance, fact1433, realises868⟩
-- 11111110000101110100101: omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness885 : (TopologyByExample.TDSpace TopologyByExample.OmegaOne) ∧ (T1Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.OmegaOne) ∧ (T2Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOne) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne) ∧ (¬(CompactSpace TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace TopologyByExample.OmegaOne) ∧ (PrespectralSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOne) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace TopologyByExample.OmegaOne) ∧ (¬(Finite TopologyByExample.OmegaOne)) ∧ (¬(Countable TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology TopologyByExample.OmegaOne) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOne)) ∧ (BaireSpace TopologyByExample.OmegaOne) := ⟨Shared02.fact370, Shared02.fact365, Shared02.fact375, Shared02.fact364, Shared02.fact388, Shared02.fact396, Shared02.fact394, Shared02.fact369, Shared02.fact392, Shared02.fact372, Shared02.fact371, Shared02.fact384, Shared02.fact377, Shared02.fact382, Shared02.fact383, Shared02.fact376, Shared02.fact391, Shared02.fact380, Shared02.fact389, Shared02.fact387, Shared02.fact390, Shared02.fact393, Shared02.fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises885 : Core.studyRow (TopologyByExample.OmegaOne) = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  Core.mk_realises 5433471 (dec_true Shared02.fact370) (dec_true Shared02.fact365) (dec_true Shared02.fact375) (dec_true Shared02.fact364) (dec_true Shared02.fact388) (dec_true Shared02.fact396) (dec_true Shared02.fact394) (dec_false Shared02.fact369) (dec_false Shared02.fact392) (dec_false Shared02.fact372) (dec_false Shared02.fact371) (dec_true Shared02.fact384) (dec_false Shared02.fact377) (dec_true Shared02.fact382) (dec_true Shared02.fact383) (dec_true Shared02.fact376) (dec_false Shared02.fact391) (dec_true Shared02.fact380) (dec_false Shared02.fact389) (dec_false Shared02.fact387) (dec_true Shared02.fact390) (dec_false Shared02.fact393) (dec_true Shared02.fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow885 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOne), inferInstance, Shared02.fact395, realises885⟩
-- 00000000001101010000111: closed-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness975 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises975 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  Core.mk_realises 7384064 (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_true fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_true fact1456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow975 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1457, realises975⟩
-- 00000000001111010000111: sum(unit-interval-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness987 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises987 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  Core.mk_realises 7388160 (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_true fact1469) (dec_true fact1470) (dec_true fact1471) (dec_false fact1472) (dec_true fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow987 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1481, realises987⟩
-- 00000000011101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness998 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1483, fact1484, fact1485, fact1486, fact1488, fact1490, fact1492, fact1494, fact1496, fact1498, fact1500, fact1502, fact1503, fact1505, fact1507, fact1509, fact1510, fact1511, fact1512, fact1514, fact1516, fact1518, fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises998 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  Core.mk_realises 7400960 (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1488) (dec_false fact1490) (dec_false fact1492) (dec_false fact1494) (dec_false fact1496) (dec_true fact1498) (dec_true fact1500) (dec_true fact1502) (dec_false fact1503) (dec_true fact1505) (dec_true fact1507) (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1514) (dec_true fact1516) (dec_true fact1518) (dec_true fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow998 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1522, realises998⟩
-- 00000000011111110000111: sum(power-nat-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1009 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1482, fact1523, fact1524, fact1525, fact1487, fact1489, fact1491, fact1493, fact1495, fact1497, fact1499, fact1501, fact1526, fact1504, fact1506, fact1508, fact1527, fact1528, fact1529, fact1513, fact1515, fact1517, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1009 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  Core.mk_realises 7405056 (dec_false fact1482) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1487) (dec_false fact1489) (dec_false fact1491) (dec_false fact1493) (dec_false fact1495) (dec_true fact1497) (dec_true fact1499) (dec_true fact1501) (dec_true fact1526) (dec_true fact1504) (dec_true fact1506) (dec_true fact1508) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1513) (dec_true fact1515) (dec_true fact1517) (dec_true fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1009 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1521, realises1009⟩
-- 00001000000101100001111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1030 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1530, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1030 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  Core.mk_realises 7890960 (dec_false fact1530) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_false fact1546) (dec_true fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1030 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1557, realises1030⟩
-- 00001110111101100001111: sum(nat-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1040 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1040 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  Core.mk_realises 7892848 (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_false fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_false fact1570) (dec_true fact1571) (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1040 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1581, realises1040⟩
-- 10001111111101100001111: product(khalimsky-line, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1042 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared01.fact728, Shared01.fact734, Shared01.fact717, Shared01.fact739, Shared02.fact1024, Shared01.fact740, Shared01.fact725, Shared01.fact685, Shared02.fact1025, Shared01.fact687, Shared02.fact1022, Shared03.fact138, Shared03.fact124, Shared03.fact170, Shared02.fact1001, Shared03.fact117, Shared03.fact176, Shared01.fact741, Shared01.fact709, Shared03.fact149, Shared02.fact1015, Shared02.fact1029, Shared02.fact994⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1042 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  Core.mk_realises 7892977 (dec_true Shared01.fact728) (dec_false Shared01.fact734) (dec_false Shared01.fact717) (dec_false Shared01.fact739) (dec_true Shared02.fact1024) (dec_true Shared01.fact740) (dec_true Shared01.fact725) (dec_true Shared01.fact685) (dec_true Shared02.fact1025) (dec_true Shared01.fact687) (dec_true Shared02.fact1022) (dec_true Shared03.fact138) (dec_false Shared03.fact124) (dec_true Shared03.fact170) (dec_true Shared02.fact1001) (dec_false Shared03.fact117) (dec_false Shared03.fact176) (dec_false Shared01.fact741) (dec_false Shared01.fact709) (dec_true Shared03.fact149) (dec_true Shared02.fact1015) (dec_true Shared02.fact1029) (dec_true Shared02.fact994)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1042 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact197, realises1042⟩
-- 00001000000111100001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1045 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1582, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1045 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  Core.mk_realises 7895056 (dec_false fact1582) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_true fact1602) (dec_true fact1603) (dec_true fact1604) (dec_true fact1605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1045 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1606, realises1045⟩
-- 00000000011101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1079 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1607, fact1608, fact1609, fact1610, fact1612, fact1614, fact1616, fact1617, fact1619, fact1621, fact1623, fact1625, fact1627, fact1629, fact1631, fact1633, fact1635, fact1636, fact1637, fact1639, fact1641, fact1643, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1079 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  Core.mk_realises 7925248 (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1612) (dec_false fact1614) (dec_false fact1616) (dec_false fact1617) (dec_false fact1619) (dec_true fact1621) (dec_true fact1623) (dec_true fact1625) (dec_false fact1627) (dec_true fact1629) (dec_true fact1631) (dec_true fact1633) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1639) (dec_true fact1641) (dec_true fact1643) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1079 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1647, realises1079⟩
-- 10000001011101110001111: sum(khalimsky-line, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1080 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1648, fact1649, fact1650, fact1651, fact1611, fact1613, fact1615, fact1652, fact1618, fact1620, fact1622, fact1624, fact1626, fact1628, fact1630, fact1632, fact1634, fact1653, fact1654, fact1638, fact1640, fact1642, fact1644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1080 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  Core.mk_realises 7925377 (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1611) (dec_false fact1613) (dec_false fact1615) (dec_true fact1652) (dec_false fact1618) (dec_true fact1620) (dec_true fact1622) (dec_true fact1624) (dec_false fact1626) (dec_true fact1628) (dec_true fact1630) (dec_true fact1632) (dec_false fact1634) (dec_false fact1653) (dec_false fact1654) (dec_true fact1638) (dec_true fact1640) (dec_true fact1642) (dec_true fact1644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1080 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1646, realises1080⟩
-- 00000000011111111001111: sum(nat-top-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1106 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  Core.mk_realises 7994880 (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_true fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1678, realises1106⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
