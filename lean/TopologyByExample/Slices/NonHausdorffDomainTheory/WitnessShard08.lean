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
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp7 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp8 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp9 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp12 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp20 := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp33 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp34 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp35 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp36 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp38 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp40 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp41 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp43 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp44 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp45 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp47 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp48 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp50 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp52 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp53 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp57 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp58 := (TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp59 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp60 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := (CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp63 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace
private noncomputable abbrev sp65 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)
private noncomputable abbrev sp67 := (CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp31) :=
  propLogic39 _ _ _ Shared00.fact314 Shared02.fact872 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp31)) :=
  propLogic38 _ _ _ Shared02.fact878 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic38 _ _ _ Shared02.fact862 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp31)) :=
  propLogic38 _ _ _ Shared02.fact879 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp31) :=
  propLogic39 _ _ _ Shared00.fact332 Shared02.fact859 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic38 _ _ _ Shared02.fact880 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic38 _ _ _ Shared02.fact868 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic40 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic40 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic40 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic40 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic39 _ _ _ Shared00.fact328 Shared02.fact855 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp31)) :=
  propLogic40 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : LocallyCompactSpace (sp31) :=
  propLogic39 _ _ _ Shared00.fact326 Shared02.fact863 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : PrespectralSpace (sp31) :=
  propLogic39 _ _ _ Shared00.fact327 Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic38 _ _ _ Shared02.fact848 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic40 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic38 _ _ _ Shared02.fact881 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp31)) :=
  propLogic40 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : ¬(Countable (sp31)) :=
  propLogic40 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp31)) :=
  propLogic38 _ _ _ Shared02.fact861 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp31)) :=
  propLogic40 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp31)) :=
  propLogic38 _ _ _ Shared02.fact845 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp31) :=
  propLogic39 _ _ _ Shared00.fact339 Shared02.fact873 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp26) :=
  propLogic18 _ _ _ Shared00.fact314 Shared03.fact514 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp26) :=
  propLogic18 _ _ _ Shared00.fact309 Shared03.fact516 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic14 _ _ _ Shared03.fact510 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp26)) :=
  propLogic14 _ _ _ Shared03.fact519 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp26) :=
  propLogic18 _ _ _ Shared00.fact332 Shared03.fact507 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic14 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic14 _ _ _ Shared03.fact512 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic18 _ _ _ Shared00.fact328 Shared03.fact505 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : ¬(CompactSpace (sp26)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : LocallyCompactSpace (sp26) :=
  propLogic18 _ _ _ Shared00.fact326 Shared03.fact511 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : PrespectralSpace (sp26) :=
  propLogic18 _ _ _ Shared00.fact327 Shared03.fact504 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic14 _ _ _ Shared03.fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic14 _ _ _ Shared03.fact523 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp26)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp26)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp26)) :=
  propLogic14 _ _ _ Shared03.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp26)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp26)) :=
  propLogic14 _ _ _ Shared03.fact502 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp26) :=
  propLogic18 _ _ _ Shared00.fact339 Shared03.fact515 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact314 Shared00.fact605 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact49 : ¬(T1Space (sp52)) :=
  propLogic14 _ _ _ Shared00.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact600 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact51 : ¬(T2Space (sp52)) :=
  propLogic14 _ _ _ Shared00.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact597 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact610 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact604 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact328 Shared00.fact595 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(CompactSpace (sp52)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : LocallyCompactSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact326 Shared00.fact601 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : PrespectralSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact327 Shared00.fact594 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact320 Shared00.fact592 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(Finite (sp52)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(Countable (sp52)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(FirstCountableTopology (sp52)) :=
  propLogic14 _ _ _ Shared00.fact599 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(SecondCountableTopology (sp52)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(BaireSpace (sp52)) :=
  propLogic14 _ _ _ Shared00.fact589 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : T0Space (sp52) :=
  propLogic18 _ _ _ Shared00.fact339 Shared00.fact606 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : TopologyByExample.TDSpace (sp33) :=
  propLogic56 _ _ _ Shared00.fact314 Shared00.fact363 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact73 : ¬(T1Space (sp33)) :=
  propLogic20 _ _ _ Shared00.fact365 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic20 _ _ _ Shared00.fact357 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact75 : ¬(T2Space (sp33)) :=
  propLogic20 _ _ _ Shared00.fact366 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact76 : TopologyByExample.DSpace (sp33) :=
  propLogic56 _ _ _ Shared00.fact332 Shared00.fact353 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact77 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic20 _ _ _ Shared00.fact367 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic20 _ _ _ Shared00.fact361 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact79 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic13 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic13 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic13 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic13 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact83 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic56 _ _ _ Shared00.fact328 Shared00.fact350 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact84 : ¬(CompactSpace (sp33)) :=
  propLogic13 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact85 : LocallyCompactSpace (sp33) :=
  propLogic56 _ _ _ Shared00.fact326 Shared00.fact358 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact86 : PrespectralSpace (sp33) :=
  propLogic56 _ _ _ Shared00.fact327 Shared00.fact349 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact87 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic56 _ _ _ Shared00.fact320 Shared00.fact348 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic20 _ _ _ Shared00.fact368 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact90 : ¬(Finite (sp33)) :=
  propLogic13 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact91 : ¬(Countable (sp33)) :=
  propLogic13 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact92 : ¬(FirstCountableTopology (sp33)) :=
  propLogic20 _ _ _ Shared00.fact356 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact93 : ¬(SecondCountableTopology (sp33)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact94 : ¬(BaireSpace (sp33)) :=
  propLogic20 _ _ _ Shared00.fact345 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact95 : T0Space (sp33) :=
  propLogic56 _ _ _ Shared00.fact339 Shared00.fact364 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact96 : TopologyByExample.TDSpace (sp59) :=
  propLogic39 _ _ _ Shared00.fact314 Shared03.fact513 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : T1Space (sp59) :=
  propLogic39 _ _ _ Shared00.fact309 Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact509 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact99 : ¬(T2Space (sp59)) :=
  propLogic38 _ _ _ Shared03.fact518 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : TopologyByExample.DSpace (sp59) :=
  propLogic39 _ _ _ Shared00.fact332 Shared03.fact506 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact244 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact245 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic38 _ _ _ Shared03.fact82 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact237 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact89 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact88 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact107 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic39 _ _ _ Shared00.fact328 Shared03.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(CompactSpace (sp59)) :=
  propLogic40 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact109 : LocallyCompactSpace (sp59) :=
  propLogic39 _ _ _ Shared00.fact326 Shared03.fact114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : PrespectralSpace (sp59) :=
  propLogic39 _ _ _ Shared00.fact327 Shared03.fact113 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic39 _ _ _ Shared00.fact320 Shared02.fact6 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic40 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact522 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : ¬(Finite (sp59)) :=
  propLogic38 _ _ _ Shared03.fact219 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : ¬(Countable (sp59)) :=
  propLogic40 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : ¬(FirstCountableTopology (sp59)) :=
  propLogic38 _ _ _ Shared03.fact81 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(SecondCountableTopology (sp59)) :=
  propLogic38 _ _ _ Shared03.fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : ¬(BaireSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact500 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : T0Space (sp59) :=
  propLogic39 _ _ _ Shared00.fact339 Shared03.fact166 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact121 : ¬(T1Space (sp37)) :=
  propLogic40 _ _ _ Shared01.fact199 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact122 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic40 _ _ _ Shared01.fact193 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact123 : ¬(T2Space (sp37)) :=
  propLogic40 _ _ _ Shared01.fact200 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact124 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic85 _ _ Shared03.fact215 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact125 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact126 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact70 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact127 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact71 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact128 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic40 _ _ _ Shared03.fact40 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact129 : ¬(TopologyByExample.ScottTopologySpace (sp64)) := TopologyByExample.natUpperClosedExt_not_scottTopologySpace
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic38 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact45 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact44 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact53 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact134 : ¬(CompactSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact51 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact135 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact54 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact136 : ¬(PrespectralSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact55 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact137 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic67 _ _ Shared03.fact1133 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact138 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic39 _ _ _ Shared03.fact49 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic40 _ _ _ Shared03.fact64 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic40 _ _ _ Shared01.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact141 : ¬(Finite (sp37)) :=
  propLogic40 _ _ _ Shared03.fact58 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact142 : Countable (sp64) :=
  propLogic67 _ _ Shared03.fact211 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact143 : Countable (sp37) :=
  propLogic39 _ _ _ Shared03.fact42 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact144 : ¬(FirstCountableTopology (sp37)) :=
  propLogic40 _ _ _ Shared03.fact39 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact145 : ¬(SecondCountableTopology (sp37)) :=
  propLogic40 _ _ _ Shared03.fact43 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact146 : ¬(BaireSpace (sp37)) :=
  propLogic40 _ _ _ Shared01.fact184 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact147 : T0Space (sp64) :=
  propLogic67 _ _ Shared03.fact255 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact148 : T0Space (sp37) :=
  propLogic39 _ _ _ Shared03.fact75 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp64)))
private theorem fact149 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic15 _ _ fact120 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h301 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition151 : Nonempty (sp37) := by
  have h302 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h302
  have h300 : Nonempty (sp37) := inferInstance
  exact h300
private theorem fact152 : ¬(T1Space (sp14)) :=
  have _h303 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact153 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h306 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact154 : ¬(T2Space (sp14)) :=
  have _h309 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact155 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic15 _ _ fact125 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact156 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic15 _ _ fact126 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact157 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic15 _ _ fact127 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact158 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ fact128 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact159 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic15 _ _ fact130 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact160 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic15 _ _ fact131 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact161 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic15 _ _ fact132 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact162 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic15 _ _ fact133 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact163 : CompactSpace (sp14) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact164 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic15 _ _ fact135 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact165 : ¬(PrespectralSpace (sp14)) :=
  propLogic15 _ _ fact136 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact166 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic19 _ _ fact138 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic15 _ _ fact139 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact168 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h338 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact169 : ¬(Finite (sp14)) :=
  propLogic15 _ _ fact141 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact170 : Countable (sp14) :=
  propLogic19 _ _ fact143 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact171 : ¬(FirstCountableTopology (sp14)) :=
  propLogic15 _ _ fact144 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact172 : ¬(SecondCountableTopology (sp14)) :=
  propLogic15 _ _ fact145 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact173 : ¬(BaireSpace (sp14)) :=
  propLogic15 _ _ fact146 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact174 : T0Space (sp14) :=
  propLogic19 _ _ fact148 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact175 : TopologyByExample.TDSpace (sp36) :=
  propLogic18 _ _ _ Shared00.fact314 Shared01.fact444 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(T1Space (sp36)) :=
  propLogic14 _ _ _ Shared01.fact447 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic14 _ _ _ Shared01.fact432 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(T2Space (sp36)) :=
  propLogic14 _ _ _ Shared01.fact449 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic14 _ _ _ Shared01.fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic14 _ _ _ Shared01.fact450 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic14 _ _ _ Shared01.fact442 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact185 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact186 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic18 _ _ _ Shared00.fact328 Shared01.fact421 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact187 : ¬(CompactSpace (sp36)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact188 : LocallyCompactSpace (sp36) :=
  propLogic18 _ _ _ Shared00.fact326 Shared01.fact433 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact189 : PrespectralSpace (sp36) :=
  propLogic18 _ _ _ Shared00.fact327 Shared01.fact418 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact190 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic14 _ _ _ Shared01.fact413 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic14 _ _ _ Shared01.fact451 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(Finite (sp36)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(Countable (sp36)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : FirstCountableTopology (sp36) :=
  propLogic18 _ _ _ Shared00.fact334 Shared01.fact430 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(SecondCountableTopology (sp36)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : ¬(BaireSpace (sp36)) :=
  propLogic14 _ _ _ Shared01.fact410 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : T0Space (sp36) :=
  propLogic18 _ _ _ Shared00.fact339 Shared01.fact446 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact576 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(T1Space (sp18)) :=
  propLogic38 _ _ _ Shared00.fact579 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact569 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : ¬(T2Space (sp18)) :=
  propLogic38 _ _ _ Shared00.fact581 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : TopologyByExample.DSpace (sp18) :=
  propLogic39 _ _ _ Shared00.fact627 Shared00.fact560 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact575 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic38 _ _ _ Shared00.fact535 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact573 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact542 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact548 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic39 _ _ _ Shared00.fact624 Shared00.fact558 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(CompactSpace (sp18)) :=
  propLogic40 _ _ _ Shared00.fact621 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : LocallyCompactSpace (sp18) :=
  propLogic39 _ _ _ Shared00.fact628 Shared00.fact570 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : PrespectralSpace (sp18) :=
  propLogic39 _ _ _ Shared00.fact622 Shared00.fact555 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact214 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic40 _ _ _ Shared00.fact620 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic40 _ _ _ Shared00.fact630 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact585 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(Finite (sp18)) :=
  propLogic38 _ _ _ Shared00.fact564 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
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
private theorem fact220 : ¬(Countable (sp61)) :=
  have _h441 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h443 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic38 _ _ _ Shared03.fact28 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact221 : ¬(Countable (sp18)) :=
  propLogic40 _ _ _ fact220 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : FirstCountableTopology (sp61) :=
  propLogic37 _ _ _ Shared00.fact334 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact223 : FirstCountableTopology (sp18) :=
  propLogic39 _ _ _ fact222 Shared00.fact567 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(SecondCountableTopology (sp61)) :=
  have _h452 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic21 _ _ Shared00.fact337 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact225 : ¬(SecondCountableTopology (sp18)) :=
  propLogic40 _ _ _ fact224 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(BaireSpace (sp18)) :=
  propLogic38 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : T0Space (sp18) :=
  propLogic39 _ _ _ Shared00.fact632 Shared00.fact578 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : TopologyByExample.TDSpace (sp48) :=
  propLogic18 _ _ _ Shared00.fact314 Shared03.fact619 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : T1Space (sp48) :=
  propLogic18 _ _ _ Shared00.fact309 Shared03.fact622 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic14 _ _ _ Shared03.fact610 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(T2Space (sp48)) :=
  propLogic14 _ _ _ Shared03.fact623 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : TopologyByExample.DSpace (sp48) :=
  propLogic18 _ _ _ Shared00.fact332 Shared03.fact605 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic14 _ _ _ Shared03.fact624 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic14 _ _ _ Shared03.fact617 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic18 _ _ _ Shared00.fact328 Shared03.fact602 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : ¬(CompactSpace (sp48)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : LocallyCompactSpace (sp48) :=
  propLogic18 _ _ _ Shared00.fact326 Shared03.fact611 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : PrespectralSpace (sp48) :=
  propLogic18 _ _ _ Shared00.fact327 Shared03.fact599 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic14 _ _ _ Shared03.fact594 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic14 _ _ _ Shared03.fact625 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(Finite (sp48)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact247 : ¬(Countable (sp48)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : FirstCountableTopology (sp48) :=
  propLogic18 _ _ _ Shared00.fact334 Shared03.fact609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(SecondCountableTopology (sp48)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : ¬(BaireSpace (sp48)) :=
  propLogic14 _ _ _ Shared03.fact592 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact251 : T0Space (sp48) :=
  propLogic18 _ _ _ Shared00.fact339 Shared03.fact621 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1057 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact253 : ¬(T1Space (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1060 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact254 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1051 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact255 : ¬(T2Space (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1062 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact256 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1048 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact257 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1063 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact258 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1056 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact259 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact260 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact261 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact262 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact263 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic18 _ _ _ Shared00.fact328 Shared02.fact1046 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact264 : ¬(CompactSpace (sp41)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact265 : LocallyCompactSpace (sp41) :=
  propLogic18 _ _ _ Shared00.fact326 Shared02.fact1052 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact266 : PrespectralSpace (sp41) :=
  propLogic18 _ _ _ Shared00.fact327 Shared02.fact1045 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact267 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic18 _ _ _ Shared00.fact320 Shared02.fact1043 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact268 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1066 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact270 : ¬(Finite (sp41)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact271 : ¬(Countable (sp41)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact272 : FirstCountableTopology (sp41) :=
  propLogic18 _ _ _ Shared00.fact334 Shared02.fact1049 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact273 : ¬(SecondCountableTopology (sp41)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact274 : ¬(BaireSpace (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1040 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact275 : T0Space (sp41) :=
  propLogic18 _ _ _ Shared00.fact339 Shared02.fact1058 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (sp60)))
private theorem fact276 : TopologyByExample.TDSpace (sp65) :=
  propLogic39 _ _ _ Shared00.fact314 Shared03.fact791 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact277 : ¬(T1Space (sp65)) :=
  propLogic38 _ _ _ Shared03.fact716 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact278 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact702 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact279 : ¬(T2Space (sp65)) :=
  propLogic38 _ _ _ Shared03.fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact280 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact215 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact281 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact709 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact282 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact710 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact283 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic40 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact284 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic40 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact285 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic40 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact286 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic40 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact287 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic39 _ _ _ Shared00.fact328 Shared03.fact205 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact288 : ¬(CompactSpace (sp65)) :=
  propLogic40 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact289 : LocallyCompactSpace (sp65) :=
  propLogic39 _ _ _ Shared00.fact326 Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact290 : PrespectralSpace (sp65) :=
  propLogic39 _ _ _ Shared00.fact327 Shared03.fact690 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact291 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic39 _ _ _ Shared00.fact320 Shared03.fact1133 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic40 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact293 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact722 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact294 : ¬(Finite (sp65)) :=
  propLogic38 _ _ _ Shared03.fact699 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact295 : ¬(Countable (sp65)) :=
  propLogic40 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact296 : FirstCountableTopology (sp65) :=
  propLogic39 _ _ _ Shared00.fact334 Shared03.fact784 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact297 : ¬(SecondCountableTopology (sp65)) :=
  propLogic40 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact298 : ¬(BaireSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact682 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact299 : T0Space (sp65) :=
  propLogic39 _ _ _ Shared00.fact339 Shared03.fact255 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact300 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic14 _ _ _ Shared00.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact301 : ¬(T1Space (sp50)) :=
  propLogic14 _ _ _ Shared00.fact579 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact302 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic14 _ _ _ Shared00.fact569 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact303 : ¬(T2Space (sp50)) :=
  propLogic14 _ _ _ Shared00.fact581 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact304 : TopologyByExample.DSpace (sp50) :=
  propLogic18 _ _ _ Shared00.fact332 Shared00.fact560 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact305 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic14 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact306 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic14 _ _ _ Shared00.fact575 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact307 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact308 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact309 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact310 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact311 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic18 _ _ _ Shared00.fact328 Shared00.fact558 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact312 : ¬(CompactSpace (sp50)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact313 : LocallyCompactSpace (sp50) :=
  propLogic18 _ _ _ Shared00.fact326 Shared00.fact570 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact314 : PrespectralSpace (sp50) :=
  propLogic18 _ _ _ Shared00.fact327 Shared00.fact555 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact315 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic18 _ _ _ Shared00.fact320 Shared00.fact551 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact316 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic14 _ _ _ Shared00.fact585 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact318 : ¬(Finite (sp50)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact319 : ¬(Countable (sp50)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact320 : FirstCountableTopology (sp50) :=
  propLogic18 _ _ _ Shared00.fact334 Shared00.fact567 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact321 : ¬(SecondCountableTopology (sp50)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact322 : ¬(BaireSpace (sp50)) :=
  propLogic14 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact323 : T0Space (sp50) :=
  propLogic18 _ _ _ Shared00.fact339 Shared00.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact324 : TopologyByExample.TDSpace (sp55) :=
  propLogic56 _ _ _ Shared00.fact314 Shared01.fact335 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact325 : ¬(T1Space (sp55)) :=
  propLogic20 _ _ _ Shared01.fact337 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact326 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic20 _ _ _ Shared01.fact330 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact327 : ¬(T2Space (sp55)) :=
  propLogic20 _ _ _ Shared01.fact338 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact328 : TopologyByExample.DSpace (sp55) :=
  propLogic56 _ _ _ Shared00.fact332 Shared01.fact327 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact329 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic20 _ _ _ Shared01.fact339 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic20 _ _ _ Shared01.fact334 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact331 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic13 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic13 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic13 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic13 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact335 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic56 _ _ _ Shared00.fact328 Shared01.fact325 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact336 : ¬(CompactSpace (sp55)) :=
  propLogic13 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact337 : LocallyCompactSpace (sp55) :=
  propLogic56 _ _ _ Shared00.fact326 Shared01.fact331 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact338 : PrespectralSpace (sp55) :=
  propLogic56 _ _ _ Shared00.fact327 Shared01.fact324 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact339 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic56 _ _ _ Shared00.fact320 Shared01.fact323 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic20 _ _ _ Shared01.fact340 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact342 : ¬(Finite (sp55)) :=
  propLogic13 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact343 : ¬(Countable (sp55)) :=
  propLogic13 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact344 : FirstCountableTopology (sp55) :=
  propLogic56 _ _ _ Shared00.fact334 Shared01.fact329 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact345 : ¬(SecondCountableTopology (sp55)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact346 : ¬(BaireSpace (sp55)) :=
  propLogic20 _ _ _ Shared01.fact321 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact347 : T0Space (sp55) :=
  propLogic56 _ _ _ Shared00.fact339 Shared01.fact336 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact348 : TopologyByExample.TDSpace (sp68) :=
  propLogic39 _ _ _ Shared00.fact314 Shared03.fact618 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact349 : T1Space (sp68) :=
  propLogic39 _ _ _ Shared00.fact309 Shared03.fact588 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic38 _ _ _ Shared02.fact807 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact351 : ¬(T2Space (sp68)) :=
  propLogic38 _ _ _ Shared02.fact818 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact352 : TopologyByExample.DSpace (sp68) :=
  propLogic39 _ _ _ Shared00.fact332 Shared03.fact604 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic38 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic38 _ _ _ Shared03.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic38 _ _ _ Shared02.fact761 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic38 _ _ _ Shared02.fact782 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic38 _ _ _ Shared02.fact764 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic38 _ _ _ Shared02.fact763 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic39 _ _ _ Shared00.fact328 Shared03.fact601 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact360 : ¬(CompactSpace (sp68)) :=
  propLogic40 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact361 : LocallyCompactSpace (sp68) :=
  propLogic39 _ _ _ Shared00.fact326 Shared03.fact600 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact362 : PrespectralSpace (sp68) :=
  propLogic39 _ _ _ Shared00.fact327 Shared03.fact598 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact363 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic39 _ _ _ Shared00.fact320 Shared01.fact16 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic40 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic38 _ _ _ Shared02.fact822 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact366 : ¬(Finite (sp68)) :=
  propLogic38 _ _ _ Shared02.fact804 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact367 : ¬(Countable (sp68)) :=
  propLogic40 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact368 : FirstCountableTopology (sp68) :=
  propLogic39 _ _ _ Shared00.fact334 Shared03.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact369 : ¬(SecondCountableTopology (sp68)) :=
  propLogic40 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact370 : ¬(BaireSpace (sp68)) :=
  propLogic38 _ _ _ Shared03.fact591 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact371 : T0Space (sp68) :=
  propLogic39 _ _ _ Shared00.fact339 Shared03.fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic15 _ _ fact252 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition373 : Nonempty (sp41) := by
  have h751 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h751
  have h750 : Nonempty (sp41) := inferInstance
  exact h750
private theorem fact374 : ¬(T1Space (sp17)) :=
  have _h752 : Nonempty (sp41) := condition373
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact375 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h755 : Nonempty (sp41) := condition373
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact376 : ¬(T2Space (sp17)) :=
  have _h758 : Nonempty (sp41) := condition373
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact377 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic15 _ _ fact256 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact378 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic15 _ _ fact257 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact379 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic15 _ _ fact258 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact380 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic15 _ _ fact259 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact381 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic15 _ _ fact260 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact382 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic15 _ _ fact261 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact383 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic15 _ _ fact262 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact384 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic19 _ _ fact263 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact385 : CompactSpace (sp17) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact386 : LocallyCompactSpace (sp17) :=
  propLogic19 _ _ fact265 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact387 : PrespectralSpace (sp17) :=
  propLogic19 _ _ fact266 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact388 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic19 _ _ fact267 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact389 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic15 _ _ fact268 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h787 : Nonempty (sp41) := condition373
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact391 : ¬(Finite (sp17)) :=
  propLogic15 _ _ fact270 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact392 : ¬(Countable (sp17)) :=
  propLogic15 _ _ fact271 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact393 : FirstCountableTopology (sp17) :=
  propLogic19 _ _ fact272 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact394 : ¬(SecondCountableTopology (sp17)) :=
  propLogic15 _ _ fact273 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact395 : ¬(BaireSpace (sp17)) :=
  propLogic15 _ _ fact274 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact396 : T0Space (sp17) :=
  propLogic19 _ _ fact275 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact397 : TopologyByExample.TDSpace (sp46) :=
  propLogic19 _ _ fact276 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition398 : Nonempty (sp65) := by
  have h805 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h805
  have h804 : Nonempty (sp65) := inferInstance
  exact h804
private theorem fact399 : ¬(T1Space (sp46)) :=
  have _h806 : Nonempty (sp65) := condition398
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact400 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h809 : Nonempty (sp65) := condition398
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact401 : ¬(T2Space (sp46)) :=
  have _h812 : Nonempty (sp65) := condition398
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact402 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic15 _ _ fact280 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact403 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic15 _ _ fact281 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact404 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic15 _ _ fact282 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact405 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic15 _ _ fact283 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact406 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic15 _ _ fact284 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact407 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic15 _ _ fact285 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact408 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic15 _ _ fact286 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact409 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic19 _ _ fact287 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact410 : CompactSpace (sp46) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact411 : LocallyCompactSpace (sp46) :=
  propLogic19 _ _ fact289 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact412 : PrespectralSpace (sp46) :=
  propLogic19 _ _ fact290 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact413 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic19 _ _ fact291 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact414 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic15 _ _ fact292 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact415 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h841 : Nonempty (sp65) := condition398
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact416 : ¬(Finite (sp46)) :=
  propLogic15 _ _ fact294 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact417 : ¬(Countable (sp46)) :=
  propLogic15 _ _ fact295 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact418 : FirstCountableTopology (sp46) :=
  propLogic19 _ _ fact296 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact419 : ¬(SecondCountableTopology (sp46)) :=
  propLogic15 _ _ fact297 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact420 : ¬(BaireSpace (sp46)) :=
  propLogic15 _ _ fact298 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact421 : T0Space (sp46) :=
  propLogic19 _ _ fact299 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact422 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic40 _ _ _ Shared02.fact902 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition423 : Nonempty TopologyByExample.NatUpperSpace := by
  have h859 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h859
private theorem fact424 : ¬(T1Space (sp64)) :=
  have _h860 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact425 : ¬(T1Space (sp42)) :=
  propLogic38 _ _ _ fact424 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact426 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h865 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact427 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic38 _ _ _ fact426 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact428 : ¬(T2Space (sp64)) :=
  have _h870 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact429 : ¬(T2Space (sp42)) :=
  propLogic38 _ _ _ fact428 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact430 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact431 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic85 _ _ Shared03.fact709 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact432 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic38 _ _ _ fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact433 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic85 _ _ Shared03.fact710 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact434 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic38 _ _ _ fact433 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic40 _ _ _ Shared02.fact885 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact436 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic38 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact437 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic40 _ _ _ Shared02.fact887 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact438 : TopologyByExample.CSpace (sp64) :=
  propLogic67 _ _ Shared03.fact1095 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact439 : TopologyByExample.CSpace (sp42) :=
  propLogic39 _ _ _ Shared02.fact889 fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact440 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic67 _ _ Shared03.fact205 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact441 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic39 _ _ _ Shared02.fact893 fact440 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact442 : ¬(CompactSpace (sp42)) :=
  propLogic40 _ _ _ Shared02.fact891 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact443 : LocallyCompactSpace (sp64) :=
  propLogic67 _ _ Shared03.fact204 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact444 : LocallyCompactSpace (sp42) :=
  propLogic39 _ _ _ Shared02.fact892 fact443 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact445 : ¬(PrespectralSpace (sp42)) :=
  propLogic40 _ _ _ Shared02.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact446 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic39 _ _ _ Shared02.fact890 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic40 _ _ _ Shared02.fact899 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h911 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact449 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic38 _ _ _ fact448 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact450 : ¬(Finite (sp64)) :=
  propLogic85 _ _ Shared03.fact699 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact451 : ¬(Finite (sp42)) :=
  propLogic38 _ _ _ fact450 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact452 : ¬(Countable (sp42)) :=
  propLogic40 _ _ _ Shared02.fact884 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact453 : FirstCountableTopology (sp64) :=
  propLogic67 _ _ Shared03.fact784 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact454 : FirstCountableTopology (sp42) :=
  propLogic39 _ _ _ Shared02.fact896 fact453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact455 : SecondCountableTopology (sp64) :=
  propLogic67 _ _ Shared03.fact1113 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact456 : SecondCountableTopology (sp42) :=
  propLogic39 _ _ _ Shared02.fact883 fact455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact457 : ¬(BaireSpace (sp42)) :=
  propLogic40 _ _ _ Shared02.fact888 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact458 : T0Space (sp42) :=
  propLogic39 _ _ _ Shared02.fact882 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp64)))
private theorem fact459 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic15 _ _ fact422 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition460 : Nonempty TopologyByExample.RealScottSpace := by
  have h936 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h936
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition461 : Nonempty (sp42) := by
  have h937 : Nonempty TopologyByExample.RealScottSpace := condition460
  let : Nonempty TopologyByExample.RealScottSpace := h937
  have h935 : Nonempty (sp42) := inferInstance
  exact h935
private theorem fact462 : ¬(T1Space (sp19)) :=
  have _h938 : Nonempty (sp42) := condition461
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact463 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h941 : Nonempty (sp42) := condition461
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact464 : ¬(T2Space (sp19)) :=
  have _h944 : Nonempty (sp42) := condition461
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact465 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic15 _ _ fact430 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact466 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic15 _ _ fact432 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact467 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic15 _ _ fact434 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact468 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic15 _ _ fact435 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact469 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic15 _ _ fact436 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact470 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic15 _ _ fact437 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact471 : TopologyByExample.CSpace (sp19) :=
  propLogic19 _ _ fact439 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact472 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic19 _ _ fact441 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact473 : CompactSpace (sp19) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact474 : LocallyCompactSpace (sp19) :=
  propLogic19 _ _ fact444 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact475 : ¬(PrespectralSpace (sp19)) :=
  propLogic15 _ _ fact445 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact476 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic19 _ _ fact446 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact477 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic15 _ _ fact447 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact478 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h973 : Nonempty (sp42) := condition461
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact479 : ¬(Finite (sp19)) :=
  propLogic15 _ _ fact451 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact480 : ¬(Countable (sp19)) :=
  propLogic15 _ _ fact452 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact481 : FirstCountableTopology (sp19) :=
  propLogic19 _ _ fact454 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact482 : SecondCountableTopology (sp19) :=
  propLogic19 _ _ fact456 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact483 : ¬(BaireSpace (sp19)) :=
  propLogic15 _ _ fact457 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact484 : T0Space (sp19) :=
  propLogic19 _ _ fact458 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact485 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact486 : ¬(T1Space (sp0)) :=
  propLogic13 _ _ _ Shared03.fact987 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact487 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact972 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact488 : ¬(T2Space (sp0)) :=
  propLogic13 _ _ _ Shared03.fact992 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact489 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact215 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact490 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic20 _ _ _ fact489 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact709 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact492 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic20 _ _ _ fact491 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact493 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact710 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact494 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic20 _ _ _ fact493 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact495 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic13 _ _ _ Shared03.fact945 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact496 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic38 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact497 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic20 _ _ _ fact496 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact498 : TopologyByExample.BSpace (sp64) :=
  propLogic67 _ _ Shared03.fact1091 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : TopologyByExample.BSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact1091 fact498 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact500 : TopologyByExample.BSpace (sp0) :=
  propLogic56 _ _ _ Shared03.fact948 fact499 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact501 : TopologyByExample.CSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact1095 fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact502 : TopologyByExample.CSpace (sp0) :=
  propLogic56 _ _ _ Shared03.fact950 fact501 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact503 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact205 fact440 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact504 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic56 _ _ _ Shared03.fact961 fact503 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact505 : ¬(CompactSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact956 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact506 : LocallyCompactSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact204 fact443 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact507 : LocallyCompactSpace (sp0) :=
  propLogic56 _ _ _ Shared03.fact973 fact506 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact508 : PrespectralSpace (sp64) :=
  propLogic67 _ _ Shared03.fact690 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : PrespectralSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact690 fact508 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact510 : PrespectralSpace (sp0) :=
  propLogic56 _ _ _ Shared03.fact958 fact509 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact511 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact1133 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact512 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic56 _ _ _ Shared03.fact952 fact511 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact513 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact975 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact514 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact993 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact515 : ¬(Finite (sp0)) :=
  propLogic13 _ _ _ Shared03.fact964 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact516 : ¬(Countable (sp0)) :=
  propLogic13 _ _ _ Shared03.fact962 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact517 : FirstCountableTopology (sp44) :=
  propLogic39 _ _ _ Shared03.fact784 fact453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact518 : FirstCountableTopology (sp0) :=
  propLogic56 _ _ _ Shared03.fact966 fact517 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact519 : SecondCountableTopology (sp44) :=
  propLogic39 _ _ _ Shared03.fact1113 fact455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact520 : SecondCountableTopology (sp0) :=
  propLogic56 _ _ _ Shared03.fact978 fact519 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact521 : ¬(BaireSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact682 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact522 : ¬(BaireSpace (sp0)) :=
  propLogic20 _ _ _ fact521 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact523 : T0Space (sp44) :=
  propLogic39 _ _ _ Shared03.fact255 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact524 : T0Space (sp0) :=
  propLogic56 _ _ _ Shared03.fact982 fact523 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp44)))
private theorem fact525 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic11 _ _ _ Shared03.fact491 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact526 : ¬(T1Space (sp9)) :=
  propLogic11 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact527 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic11 _ _ _ Shared03.fact494 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact528 : ¬(T2Space (sp9)) :=
  propLogic11 _ _ _ Shared03.fact497 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact529 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic14 _ _ _ fact489 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact530 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic14 _ _ _ fact491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact531 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic14 _ _ _ fact493 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact532 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic11 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic14 _ _ _ fact496 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact534 : TopologyByExample.BSpace (sp9) :=
  propLogic18 _ _ _ Shared03.fact478 fact499 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact535 : TopologyByExample.CSpace (sp9) :=
  propLogic18 _ _ _ Shared03.fact479 fact501 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact536 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic18 _ _ _ Shared03.fact488 fact503 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact537 : CompactSpace (sp64) :=
  propLogic67 _ _ Shared03.fact195 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : CompactSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact195 fact537 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact539 : CompactSpace (sp9) :=
  propLogic18 _ _ _ Shared03.fact486 fact538 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact540 : LocallyCompactSpace (sp9) :=
  propLogic18 _ _ _ Shared03.fact480 fact506 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact541 : PrespectralSpace (sp9) :=
  propLogic18 _ _ _ Shared03.fact487 fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact542 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic18 _ _ _ Shared03.fact485 fact511 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact543 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic11 _ _ _ Shared03.fact495 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact544 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic11 _ _ _ Shared03.fact499 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact545 : ¬(Finite (sp9)) :=
  propLogic11 _ _ _ Shared03.fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact546 : ¬(Countable (sp9)) :=
  propLogic11 _ _ _ Shared03.fact476 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact547 : FirstCountableTopology (sp9) :=
  propLogic18 _ _ _ Shared03.fact490 fact517 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact548 : SecondCountableTopology (sp9) :=
  propLogic18 _ _ _ Shared03.fact475 fact519 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact549 : ¬(BaireSpace (sp9)) :=
  propLogic14 _ _ _ fact521 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact550 : T0Space (sp9) :=
  propLogic18 _ _ _ Shared03.fact474 fact523 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp44)))
private theorem fact551 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact576 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact552 : ¬(T1Space (sp7)) :=
  propLogic13 _ _ _ Shared00.fact579 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact569 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact554 : ¬(T2Space (sp7)) :=
  propLogic13 _ _ _ Shared00.fact581 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact555 : TopologyByExample.DSpace (sp7) :=
  propLogic56 _ _ _ Shared00.fact560 Shared02.fact830 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact575 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic13 _ _ _ Shared00.fact535 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact559 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact573 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact560 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact542 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact561 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact548 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact562 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic56 _ _ _ Shared00.fact558 Shared03.fact1011 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact563 : ¬(CompactSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact1005 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact564 : LocallyCompactSpace (sp7) :=
  propLogic56 _ _ _ Shared00.fact570 Shared03.fact1024 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact565 : PrespectralSpace (sp7) :=
  propLogic56 _ _ _ Shared00.fact555 Shared02.fact829 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact566 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact1002 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact1027 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact585 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact569 : ¬(Finite (sp7)) :=
  propLogic13 _ _ _ Shared00.fact564 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact570 : Countable (sp7) :=
  propLogic56 _ _ _ Shared00.fact559 Shared03.fact1015 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact571 : FirstCountableTopology (sp7) :=
  propLogic56 _ _ _ Shared00.fact567 Shared02.fact832 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact572 : SecondCountableTopology (sp7) :=
  propLogic56 _ _ _ Shared00.fact574 Shared02.fact835 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact573 : ¬(BaireSpace (sp7)) :=
  propLogic13 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact574 : T0Space (sp7) :=
  propLogic56 _ _ _ Shared00.fact578 Shared03.fact1038 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp57)))
private theorem fact575 : TopologyByExample.TDSpace (sp39) :=
  propLogic18 _ _ _ Shared02.fact338 Shared01.fact542 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact576 : ¬(T1Space (sp39)) :=
  propLogic11 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact578 : ¬(T2Space (sp39)) :=
  propLogic11 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact579 : TopologyByExample.DSpace (sp39) :=
  propLogic18 _ _ _ Shared02.fact324 Shared01.fact532 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact580 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic14 _ _ _ Shared01.fact547 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic14 _ _ _ Shared01.fact541 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic14 _ _ _ Shared01.fact522 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact583 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic14 _ _ _ Shared01.fact538 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact584 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic14 _ _ _ Shared01.fact523 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact585 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic14 _ _ _ Shared01.fact525 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact586 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic18 _ _ _ Shared03.fact960 Shared01.fact529 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact587 : ¬(CompactSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact588 : LocallyCompactSpace (sp39) :=
  propLogic18 _ _ _ Shared03.fact959 Shared01.fact536 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact589 : PrespectralSpace (sp39) :=
  propLogic18 _ _ _ Shared03.fact957 Shared01.fact528 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact590 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic14 _ _ _ Shared01.fact526 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact591 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact592 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic11 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact593 : ¬(Finite (sp39)) :=
  propLogic11 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact594 : Countable (sp39) :=
  propLogic18 _ _ _ Shared03.fact976 Shared01.fact531 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact595 : FirstCountableTopology (sp39) :=
  propLogic18 _ _ _ Shared03.fact965 Shared01.fact534 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact596 : SecondCountableTopology (sp39) :=
  propLogic18 _ _ _ Shared03.fact977 Shared01.fact540 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact597 : ¬(BaireSpace (sp39)) :=
  propLogic14 _ _ _ Shared01.fact524 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact598 : T0Space (sp39) :=
  propLogic18 _ _ _ Shared03.fact981 Shared01.fact543 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp62)))
private theorem fact599 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact600 : ¬(T1Space (sp6)) :=
  propLogic40 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact601 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic40 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact602 : ¬(T2Space (sp6)) :=
  propLogic40 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact603 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic11 _ _ _ Shared03.fact215 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact604 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic38 _ _ _ fact603 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic11 _ _ _ Shared03.fact709 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact606 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic38 _ _ _ fact605 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact607 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic11 _ _ _ Shared03.fact710 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic38 _ _ _ fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact609 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic40 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact610 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic18 _ _ _ Shared03.fact1109 Shared02.fact834 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact611 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic39 _ _ _ Shared02.fact1053 fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact612 : TopologyByExample.BSpace (sp29) :=
  propLogic18 _ _ _ Shared03.fact1091 Shared02.fact825 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact613 : TopologyByExample.BSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact116 fact612 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact614 : TopologyByExample.CSpace (sp29) :=
  propLogic18 _ _ _ Shared03.fact1095 Shared02.fact827 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact615 : TopologyByExample.CSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact117 fact614 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact616 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic18 _ _ _ Shared03.fact205 Shared03.fact1011 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact617 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact119 fact616 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact618 : ¬(CompactSpace (sp29)) :=
  propLogic14 _ _ _ Shared03.fact1005 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact619 : ¬(CompactSpace (sp6)) :=
  propLogic38 _ _ _ fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact620 : LocallyCompactSpace (sp29) :=
  propLogic18 _ _ _ Shared03.fact204 Shared03.fact1024 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact621 : LocallyCompactSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact118 fact620 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact622 : PrespectralSpace (sp29) :=
  propLogic18 _ _ _ Shared03.fact690 Shared02.fact829 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact623 : PrespectralSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact543 fact622 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact624 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic14 _ _ _ Shared03.fact1002 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact625 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic38 _ _ _ fact624 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic14 _ _ _ Shared03.fact1027 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic38 _ _ _ fact626 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic40 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact629 : ¬(Finite (sp6)) :=
  propLogic40 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact630 : Countable (sp29) :=
  propLogic18 _ _ _ Shared03.fact211 Shared03.fact1015 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact631 : Countable (sp6) :=
  propLogic39 _ _ _ Shared03.fact127 fact630 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact632 : FirstCountableTopology (sp29) :=
  propLogic18 _ _ _ Shared03.fact784 Shared02.fact832 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact633 : FirstCountableTopology (sp6) :=
  propLogic39 _ _ _ Shared03.fact558 fact632 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact634 : SecondCountableTopology (sp29) :=
  propLogic18 _ _ _ Shared03.fact1113 Shared02.fact835 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact635 : SecondCountableTopology (sp6) :=
  propLogic39 _ _ _ Shared03.fact557 fact634 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact636 : ¬(BaireSpace (sp29)) :=
  propLogic11 _ _ _ Shared03.fact682 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact637 : ¬(BaireSpace (sp6)) :=
  propLogic38 _ _ _ fact636 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact638 : T0Space (sp29) :=
  propLogic18 _ _ _ Shared03.fact255 Shared03.fact1038 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact639 : T0Space (sp6) :=
  propLogic39 _ _ _ Shared03.fact167 fact638 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact640 : TopologyByExample.TDSpace (sp29) :=
  propLogic18 _ _ _ Shared03.fact791 Shared02.fact837 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact641 : ¬(T1Space (sp29)) :=
  propLogic11 _ _ _ Shared03.fact716 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact642 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic11 _ _ _ Shared03.fact702 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact643 : ¬(T2Space (sp29)) :=
  propLogic11 _ _ _ Shared03.fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact644 : AlexandrovDiscrete (sp29) :=
  propLogic18 _ _ _ Shared03.fact203 Shared02.fact824 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact645 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic11 _ _ _ Shared03.fact722 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact646 : ¬(Finite (sp29)) :=
  propLogic11 _ _ _ Shared03.fact699 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact647 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic11 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact648 : ¬(T1Space (sp35)) :=
  propLogic11 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact649 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic11 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact650 : ¬(T2Space (sp35)) :=
  propLogic11 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact651 : TopologyByExample.DSpace (sp35) :=
  propLogic18 _ _ _ Shared03.fact531 Shared01.fact532 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact652 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic14 _ _ _ Shared01.fact547 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact653 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic14 _ _ _ Shared01.fact541 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact654 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic11 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact655 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic14 _ _ _ Shared01.fact538 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact656 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic14 _ _ _ Shared01.fact523 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact657 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic14 _ _ _ Shared01.fact525 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact658 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic18 _ _ _ Shared03.fact119 Shared01.fact529 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact659 : CompactSpace (sp35) :=
  propLogic18 _ _ _ Shared03.fact106 Shared01.fact527 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact660 : LocallyCompactSpace (sp35) :=
  propLogic18 _ _ _ Shared03.fact118 Shared01.fact536 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact661 : PrespectralSpace (sp35) :=
  propLogic18 _ _ _ Shared03.fact543 Shared01.fact528 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact662 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic14 _ _ _ Shared01.fact526 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact663 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic14 _ _ _ Shared01.fact537 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact664 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic11 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact665 : ¬(Finite (sp35)) :=
  propLogic11 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact666 : Countable (sp35) :=
  propLogic18 _ _ _ Shared03.fact127 Shared01.fact531 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact667 : FirstCountableTopology (sp35) :=
  propLogic18 _ _ _ Shared03.fact558 Shared01.fact534 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact668 : SecondCountableTopology (sp35) :=
  propLogic18 _ _ _ Shared03.fact557 Shared01.fact540 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact669 : ¬(BaireSpace (sp35)) :=
  propLogic14 _ _ _ Shared01.fact524 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact670 : T0Space (sp35) :=
  propLogic18 _ _ _ Shared03.fact167 Shared01.fact543 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact671 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact1009 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact672 : ¬(T1Space (sp2)) :=
  propLogic13 _ _ _ Shared01.fact1015 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact673 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact1005 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact674 : ¬(T2Space (sp2)) :=
  propLogic13 _ _ _ Shared01.fact1020 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact675 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic20 _ _ _ fact489 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact676 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic20 _ _ _ fact491 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact677 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic20 _ _ _ fact493 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact678 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic13 _ _ _ Shared01.fact986 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact679 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic20 _ _ _ fact496 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact680 : TopologyByExample.BSpace (sp2) :=
  propLogic56 _ _ _ Shared01.fact987 fact499 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact681 : TopologyByExample.CSpace (sp2) :=
  propLogic56 _ _ _ Shared01.fact989 fact501 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact682 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic56 _ _ _ Shared01.fact995 fact503 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact683 : ¬(CompactSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact992 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact684 : LocallyCompactSpace (sp2) :=
  propLogic56 _ _ _ Shared01.fact1006 fact506 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact685 : PrespectralSpace (sp2) :=
  propLogic56 _ _ _ Shared01.fact994 fact509 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact686 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic56 _ _ _ Shared01.fact991 fact511 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact687 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact1007 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact688 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact1021 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact689 : ¬(Finite (sp2)) :=
  propLogic13 _ _ _ Shared01.fact998 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact690 : Countable (sp44) :=
  propLogic39 _ _ _ Shared03.fact211 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact691 : Countable (sp2) :=
  propLogic56 _ _ _ Shared01.fact996 fact690 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact692 : FirstCountableTopology (sp2) :=
  propLogic56 _ _ _ Shared01.fact999 fact517 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact693 : SecondCountableTopology (sp2) :=
  propLogic56 _ _ _ Shared01.fact1008 fact519 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact694 : ¬(BaireSpace (sp2)) :=
  propLogic20 _ _ _ fact521 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact695 : T0Space (sp2) :=
  propLogic56 _ _ _ Shared01.fact1010 fact523 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp44)))
private theorem fact696 : TopologyByExample.TDSpace (sp64) :=
  propLogic67 _ _ Shared03.fact791 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact697 : TopologyByExample.TDSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact791 fact696 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact698 : TopologyByExample.TDSpace (sp15) :=
  propLogic39 _ _ _ Shared02.fact338 fact697 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact699 : ¬(T1Space (sp15)) :=
  propLogic40 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic40 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact701 : ¬(T2Space (sp15)) :=
  propLogic40 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact702 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic38 _ _ _ fact489 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact703 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic38 _ _ _ fact491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact704 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic38 _ _ _ fact493 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact705 : AlexandrovDiscrete (sp64) :=
  propLogic3 _ _ Shared03.fact203 (fun _ ↦ «conditional_rule.closed-extension-alexandrov» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact706 : AlexandrovDiscrete (sp44) :=
  propLogic39 _ _ _ Shared03.fact203 fact705 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact707 : AlexandrovDiscrete (sp15) :=
  propLogic39 _ _ _ Shared03.fact946 fact706 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic38 _ _ _ fact496 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact709 : TopologyByExample.BSpace (sp15) :=
  propLogic39 _ _ _ Shared03.fact947 fact499 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact710 : TopologyByExample.CSpace (sp15) :=
  propLogic39 _ _ _ Shared03.fact949 fact501 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact711 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic39 _ _ _ Shared03.fact960 fact503 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact712 : ¬(CompactSpace (sp15)) :=
  propLogic40 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact713 : LocallyCompactSpace (sp15) :=
  propLogic39 _ _ _ Shared03.fact959 fact506 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact714 : PrespectralSpace (sp15) :=
  propLogic39 _ _ _ Shared03.fact957 fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact715 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic39 _ _ _ Shared03.fact951 fact511 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic40 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic40 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact718 : ¬(Finite (sp15)) :=
  propLogic40 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact719 : Countable (sp15) :=
  propLogic39 _ _ _ Shared03.fact976 fact690 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact720 : FirstCountableTopology (sp15) :=
  propLogic39 _ _ _ Shared03.fact965 fact517 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact721 : SecondCountableTopology (sp15) :=
  propLogic39 _ _ _ Shared03.fact977 fact519 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact722 : ¬(BaireSpace (sp15)) :=
  propLogic38 _ _ _ fact521 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact723 : T0Space (sp15) :=
  propLogic39 _ _ _ Shared03.fact981 fact523 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact724 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic11 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact725 : ¬(T1Space (sp47)) :=
  propLogic11 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic11 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact727 : ¬(T2Space (sp47)) :=
  propLogic11 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact728 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact779 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact788 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact785 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact731 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic11 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact783 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact765 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact767 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact735 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic18 _ _ _ Shared03.fact119 Shared02.fact777 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact736 : CompactSpace (sp47) :=
  propLogic18 _ _ _ Shared03.fact106 Shared02.fact772 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact737 : LocallyCompactSpace (sp47) :=
  propLogic18 _ _ _ Shared03.fact118 Shared02.fact781 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact738 : PrespectralSpace (sp47) :=
  propLogic18 _ _ _ Shared03.fact543 Shared02.fact774 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact739 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic18 _ _ _ Shared02.fact1042 Shared02.fact770 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact740 : TopologicalSpace.NoetherianSpace (sp47) :=
  propLogic18 _ _ _ Shared03.fact99 Shared02.fact769 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic11 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact742 : ¬(Finite (sp47)) :=
  propLogic11 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact743 : Countable (sp47) :=
  propLogic18 _ _ _ Shared03.fact127 Shared02.fact778 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact744 : FirstCountableTopology (sp47) :=
  propLogic18 _ _ _ Shared03.fact558 Shared02.fact780 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact745 : SecondCountableTopology (sp47) :=
  propLogic18 _ _ _ Shared03.fact557 Shared02.fact784 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact746 : ¬(BaireSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact766 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact747 : T0Space (sp47) :=
  propLogic18 _ _ _ Shared03.fact167 Shared02.fact787 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition748 : Nonempty (CofiniteTopology ℕ) := by
  have h1515 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1515
  have h1514 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1515
    exact (inferInstance))
  exact h1514
private theorem fact749 : ¬(T1Space (sp67)) :=
  have _h1516 : Nonempty (CofiniteTopology ℕ) := condition748
  have _h1517 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic20 _ _ _ Shared03.fact716 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1520 : Nonempty (CofiniteTopology ℕ) := condition748
  have _h1521 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic45 _ _ _ Shared02.fact807 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact751 : ¬(T2Space (sp67)) :=
  have _h1524 : Nonempty (CofiniteTopology ℕ) := condition748
  have _h1525 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic13 _ _ _ Shared02.fact818 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact752 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1528 : Nonempty (CofiniteTopology ℕ) := condition748
  have _h1529 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic13 _ _ _ Shared02.fact822 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact753 : ¬(Finite (sp67)) :=
  have _h1532 : Nonempty (CofiniteTopology ℕ) := condition748
  have _h1533 : Nonempty TopologyByExample.NatUpperSpace := condition423
  propLogic13 _ _ _ Shared02.fact804 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact754 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic40 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact755 : ¬(T1Space (sp12)) :=
  propLogic40 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact756 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact757 : ¬(T2Space (sp12)) :=
  propLogic40 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact758 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic38 _ _ _ fact489 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact759 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic38 _ _ _ fact491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact760 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic38 _ _ _ fact493 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact761 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic40 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact762 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic38 _ _ _ fact496 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact763 : TopologyByExample.BSpace (sp12) :=
  propLogic39 _ _ _ Shared03.fact116 fact499 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact764 : TopologyByExample.CSpace (sp12) :=
  propLogic39 _ _ _ Shared03.fact117 fact501 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact765 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic39 _ _ _ Shared03.fact119 fact503 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact766 : CompactSpace (sp12) :=
  propLogic39 _ _ _ Shared03.fact106 fact538 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact767 : LocallyCompactSpace (sp12) :=
  propLogic39 _ _ _ Shared03.fact118 fact506 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact768 : PrespectralSpace (sp12) :=
  propLogic39 _ _ _ Shared03.fact543 fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact769 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic39 _ _ _ Shared02.fact1042 fact511 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact770 : TopologicalSpace.NoetherianSpace (sp64) :=
  propLogic67 _ _ Shared03.fact194 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : TopologicalSpace.NoetherianSpace (sp44) :=
  propLogic39 _ _ _ Shared03.fact194 fact770 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact772 : TopologicalSpace.NoetherianSpace (sp12) :=
  propLogic39 _ _ _ Shared03.fact99 fact771 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact773 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact774 : ¬(Finite (sp12)) :=
  propLogic40 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact775 : Countable (sp12) :=
  propLogic39 _ _ _ Shared03.fact127 fact690 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact776 : FirstCountableTopology (sp12) :=
  propLogic39 _ _ _ Shared03.fact558 fact517 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact777 : SecondCountableTopology (sp12) :=
  propLogic39 _ _ _ Shared03.fact557 fact519 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact778 : ¬(BaireSpace (sp12)) :=
  propLogic38 _ _ _ fact521 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact779 : T0Space (sp12) :=
  propLogic39 _ _ _ Shared03.fact167 fact523 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact780 : ¬(T1Space (sp44)) :=
  propLogic40 _ _ _ Shared03.fact716 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact781 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact702 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact782 : ¬(T2Space (sp44)) :=
  propLogic40 _ _ _ Shared03.fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact783 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact722 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact784 : ¬(Finite (sp44)) :=
  propLogic40 _ _ _ Shared03.fact699 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp64)))
private theorem fact785 : TopologicalSpace.NoetherianSpace (sp60) :=
  propLogic56 _ _ _ Shared03.fact99 Shared03.fact194 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact786 : ¬(Finite (sp60)) :=
  propLogic13 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact787 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact622 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact788 : ¬(T1Space (sp20)) :=
  propLogic13 _ _ _ Shared01.fact625 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact789 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact615 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact790 : ¬(T2Space (sp20)) :=
  propLogic13 _ _ _ Shared01.fact626 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact791 : TopologyByExample.DSpace (sp20) :=
  propLogic56 _ _ _ Shared01.fact610 Shared00.fact627 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact792 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact627 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact793 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact620 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact794 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic13 _ _ _ Shared01.fact589 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact795 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact618 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact796 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact592 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact797 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact599 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact798 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic56 _ _ _ Shared01.fact606 Shared00.fact624 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact799 : ¬(CompactSpace (sp20)) :=
  propLogic20 _ _ _ Shared00.fact621 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact800 : LocallyCompactSpace (sp20) :=
  propLogic56 _ _ _ Shared01.fact616 Shared00.fact628 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact801 : PrespectralSpace (sp20) :=
  propLogic56 _ _ _ Shared01.fact604 Shared00.fact622 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact802 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic20 _ _ _ Shared00.fact620 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact803 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic20 _ _ _ Shared00.fact630 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact804 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact628 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact805 : ¬(Finite (sp20)) :=
  propLogic13 _ _ _ Shared01.fact613 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact806 : ¬(Countable (sp20)) :=
  propLogic13 _ _ _ Shared01.fact607 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact807 : ¬(FirstCountableTopology (sp20)) :=
  propLogic13 _ _ _ Shared01.fact614 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact808 : ¬(SecondCountableTopology (sp20)) :=
  propLogic13 _ _ _ Shared01.fact619 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact809 : BaireSpace (sp20) :=
  propLogic56 _ _ _ Shared01.fact598 Shared00.fact618 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact810 : T0Space (sp20) :=
  propLogic56 _ _ _ Shared01.fact623 Shared00.fact632 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := (sp61)))
private theorem fact811 : TopologyByExample.TDSpace (sp45) :=
  propLogic18 _ _ _ Shared00.fact314 Shared01.fact577 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact812 : ¬(T1Space (sp45)) :=
  propLogic14 _ _ _ Shared01.fact580 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact813 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic14 _ _ _ Shared01.fact572 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact814 : ¬(T2Space (sp45)) :=
  propLogic14 _ _ _ Shared01.fact582 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact815 : TopologyByExample.DSpace (sp45) :=
  propLogic18 _ _ _ Shared00.fact332 Shared01.fact567 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact816 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic14 _ _ _ Shared01.fact583 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact817 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic14 _ _ _ Shared01.fact575 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact818 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact819 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact820 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact821 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact822 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic18 _ _ _ Shared00.fact328 Shared01.fact560 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact823 : ¬(CompactSpace (sp45)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact824 : LocallyCompactSpace (sp45) :=
  propLogic18 _ _ _ Shared00.fact326 Shared01.fact573 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact825 : PrespectralSpace (sp45) :=
  propLogic18 _ _ _ Shared00.fact327 Shared01.fact557 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact826 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic14 _ _ _ Shared01.fact552 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact827 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact828 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic14 _ _ _ Shared01.fact586 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact829 : ¬(Finite (sp45)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact830 : ¬(Countable (sp45)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact831 : ¬(FirstCountableTopology (sp45)) :=
  propLogic14 _ _ _ Shared01.fact569 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact832 : ¬(SecondCountableTopology (sp45)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact833 : BaireSpace (sp45) :=
  propLogic18 _ _ _ Shared00.fact318 Shared01.fact551 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact834 : T0Space (sp45) :=
  propLogic18 _ _ _ Shared00.fact339 Shared01.fact579 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact835 : TopologyByExample.TDSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact314 Shared03.fact645 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact836 : T1Space (sp49) :=
  propLogic18 _ _ _ Shared00.fact309 Shared03.fact647 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact837 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact639 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact838 : ¬(T2Space (sp49)) :=
  propLogic14 _ _ _ Shared03.fact648 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact839 : TopologyByExample.DSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact332 Shared03.fact636 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact840 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact649 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact841 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact842 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact843 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact844 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact845 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact846 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact328 Shared03.fact634 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact847 : ¬(CompactSpace (sp49)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact848 : LocallyCompactSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact326 Shared03.fact640 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact849 : PrespectralSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact327 Shared03.fact633 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact850 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact630 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact851 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact852 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact650 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact853 : ¬(Finite (sp49)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact854 : ¬(Countable (sp49)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact855 : ¬(FirstCountableTopology (sp49)) :=
  propLogic14 _ _ _ Shared03.fact638 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact856 : ¬(SecondCountableTopology (sp49)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact857 : BaireSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact318 Shared03.fact628 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact858 : T0Space (sp49) :=
  propLogic18 _ _ _ Shared00.fact339 Shared03.fact646 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact859 : TopologyByExample.TDSpace (sp25) :=
  propLogic19 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition860 : Nonempty (sp52) := by
  have h1749 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h1749
  have h1748 : Nonempty (sp52) := inferInstance
  exact h1748
private theorem fact861 : ¬(T1Space (sp25)) :=
  have _h1750 : Nonempty (sp52) := condition860
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1753 : Nonempty (sp52) := condition860
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact863 : ¬(T2Space (sp25)) :=
  have _h1756 : Nonempty (sp52) := condition860
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact864 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic15 _ _ fact52 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic15 _ _ fact53 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic15 _ _ fact54 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic12 _ _ fact55 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact868 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic24 _ _ _ fact56 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic15 _ _ fact57 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic15 _ _ fact58 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact871 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic19 _ _ fact59 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact872 : ¬(CompactSpace (sp25)) :=
  propLogic15 _ _ fact60 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact873 : LocallyCompactSpace (sp25) :=
  propLogic19 _ _ fact61 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact874 : PrespectralSpace (sp25) :=
  propLogic19 _ _ fact62 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact875 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic19 _ _ fact63 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic15 _ _ fact64 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1785 : Nonempty (sp52) := condition860
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact878 : ¬(Finite (sp25)) :=
  propLogic15 _ _ fact66 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact879 : ¬(Countable (sp25)) :=
  propLogic15 _ _ fact67 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact880 : ¬(FirstCountableTopology (sp25)) :=
  propLogic15 _ _ fact68 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact881 : ¬(SecondCountableTopology (sp25)) :=
  propLogic15 _ _ fact69 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact882 : BaireSpace (sp25) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact883 : T0Space (sp25) :=
  propLogic19 _ _ fact71 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact884 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic14 _ _ _ Shared01.fact622 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact885 : ¬(T1Space (sp53)) :=
  propLogic14 _ _ _ Shared01.fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact886 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic14 _ _ _ Shared01.fact615 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact887 : ¬(T2Space (sp53)) :=
  propLogic14 _ _ _ Shared01.fact626 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact888 : TopologyByExample.DSpace (sp53) :=
  propLogic18 _ _ _ Shared00.fact332 Shared01.fact610 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact889 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic14 _ _ _ Shared01.fact627 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact890 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic14 _ _ _ Shared01.fact620 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact891 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact894 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared00.fact328 Shared01.fact606 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact896 : ¬(CompactSpace (sp53)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact897 : LocallyCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared00.fact326 Shared01.fact616 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact898 : PrespectralSpace (sp53) :=
  propLogic18 _ _ _ Shared00.fact327 Shared01.fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact899 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic18 _ _ _ Shared00.fact320 Shared01.fact601 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic14 _ _ _ Shared01.fact628 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact902 : ¬(Finite (sp53)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact903 : ¬(Countable (sp53)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact904 : ¬(FirstCountableTopology (sp53)) :=
  propLogic14 _ _ _ Shared01.fact614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact905 : ¬(SecondCountableTopology (sp53)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact906 : BaireSpace (sp53) :=
  propLogic18 _ _ _ Shared00.fact318 Shared01.fact598 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact907 : T0Space (sp53) :=
  propLogic18 _ _ _ Shared00.fact339 Shared01.fact623 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact908 : TopologyByExample.TDSpace (sp56) :=
  propLogic56 _ _ _ Shared00.fact314 Shared03.fact467 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact909 : ¬(T1Space (sp56)) :=
  propLogic20 _ _ _ Shared03.fact470 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact910 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic20 _ _ _ Shared03.fact460 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact911 : ¬(T2Space (sp56)) :=
  propLogic20 _ _ _ Shared03.fact471 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact912 : TopologyByExample.DSpace (sp56) :=
  propLogic56 _ _ _ Shared00.fact332 Shared03.fact454 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact913 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic20 _ _ _ Shared03.fact472 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact914 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic20 _ _ _ Shared03.fact466 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact915 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic13 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact916 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic13 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact917 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic13 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact918 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic13 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact919 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic56 _ _ _ Shared00.fact328 Shared03.fact449 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact920 : ¬(CompactSpace (sp56)) :=
  propLogic13 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact921 : LocallyCompactSpace (sp56) :=
  propLogic56 _ _ _ Shared00.fact326 Shared03.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact922 : PrespectralSpace (sp56) :=
  propLogic56 _ _ _ Shared00.fact327 Shared03.fact446 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact923 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic56 _ _ _ Shared00.fact320 Shared03.fact444 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact924 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic13 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact925 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic20 _ _ _ Shared03.fact473 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact926 : ¬(Finite (sp56)) :=
  propLogic13 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact927 : ¬(Countable (sp56)) :=
  propLogic13 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact928 : ¬(FirstCountableTopology (sp56)) :=
  propLogic20 _ _ _ Shared03.fact458 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact929 : ¬(SecondCountableTopology (sp56)) :=
  propLogic13 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact930 : BaireSpace (sp56) :=
  propLogic56 _ _ _ Shared00.fact318 Shared03.fact440 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact931 : T0Space (sp56) :=
  propLogic56 _ _ _ Shared00.fact339 Shared03.fact469 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact932 : TopologyByExample.TDSpace (sp69) :=
  propLogic39 _ _ _ Shared00.fact314 Shared03.fact462 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact933 : T1Space (sp69) :=
  propLogic39 _ _ _ Shared00.fact309 Shared03.fact432 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact934 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic38 _ _ _ Shared01.fact571 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact935 : ¬(T2Space (sp69)) :=
  propLogic38 _ _ _ Shared01.fact581 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact936 : TopologyByExample.DSpace (sp69) :=
  propLogic39 _ _ _ Shared00.fact332 Shared03.fact433 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact937 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact434 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact938 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact435 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact939 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic38 _ _ _ Shared03.fact430 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact940 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact941 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact437 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact942 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact436 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact943 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic39 _ _ _ Shared00.fact328 Shared03.fact448 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact944 : ¬(CompactSpace (sp69)) :=
  propLogic40 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact945 : LocallyCompactSpace (sp69) :=
  propLogic39 _ _ _ Shared00.fact326 Shared03.fact447 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact946 : PrespectralSpace (sp69) :=
  propLogic39 _ _ _ Shared00.fact327 Shared03.fact445 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact947 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic39 _ _ _ Shared00.fact320 Shared03.fact443 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic40 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact949 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic38 _ _ _ Shared01.fact585 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact950 : ¬(Finite (sp69)) :=
  propLogic38 _ _ _ Shared03.fact456 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact951 : ¬(Countable (sp69)) :=
  propLogic38 _ _ _ Shared03.fact452 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact952 : ¬(FirstCountableTopology (sp69)) :=
  propLogic38 _ _ _ Shared03.fact429 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact953 : ¬(SecondCountableTopology (sp69)) :=
  propLogic38 _ _ _ Shared03.fact455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact954 : BaireSpace (sp69) :=
  propLogic39 _ _ _ Shared00.fact318 Shared03.fact439 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact955 : T0Space (sp69) :=
  propLogic39 _ _ _ Shared00.fact339 Shared03.fact468 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact956 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic15 _ _ fact120 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact957 : ¬(T1Space (sp13)) :=
  have _h1946 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact958 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1949 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact959 : ¬(T2Space (sp13)) :=
  have _h1952 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact960 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic15 _ _ fact125 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact961 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic15 _ _ fact126 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact962 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic15 _ _ fact127 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact963 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic12 _ _ fact128 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact964 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic24 _ _ _ fact130 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact965 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic15 _ _ fact131 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact966 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic15 _ _ fact132 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact967 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic15 _ _ fact133 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact968 : ¬(CompactSpace (sp13)) :=
  propLogic15 _ _ fact134 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact969 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic15 _ _ fact135 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact970 : ¬(PrespectralSpace (sp13)) :=
  propLogic15 _ _ fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact971 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic19 _ _ fact138 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic15 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1981 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact974 : ¬(Finite (sp13)) :=
  propLogic15 _ _ fact141 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact975 : Countable (sp13) :=
  propLogic19 _ _ fact143 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact976 : ¬(FirstCountableTopology (sp13)) :=
  propLogic15 _ _ fact144 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact977 : ¬(SecondCountableTopology (sp13)) :=
  propLogic15 _ _ fact145 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact978 : BaireSpace (sp13) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact979 : T0Space (sp13) :=
  propLogic19 _ _ fact148 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact980 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic85 _ _ fact149 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact981 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic85 _ _ fact155 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact982 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact981 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp3)))
private theorem fact983 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic85 _ _ fact156 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic0 _ _ fact983 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact985 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact986 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2010 : Nonempty (sp37) := condition151
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact987 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic21 _ _ fact986 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact988 : ¬(T2Space (sp3)) :=
  propLogic32 _ _ _ fact985 fact987 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact989 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic85 _ _ fact157 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic21 _ _ fact158 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact991 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact159 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic85 _ _ fact160 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic85 _ _ fact161 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact994 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic85 _ _ fact162 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact995 : CompactSpace (sp3) :=
  propLogic67 _ _ fact163 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact996 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic85 _ _ fact164 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact997 : ¬(PrespectralSpace (sp3)) :=
  propLogic85 _ _ fact165 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact998 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic67 _ _ fact166 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic85 _ _ fact167 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1000 : LocallyPathConnectedSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1001 : LocallyConnectedSpace (sp3) :=
  propLogic3 _ _ fact1000 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact1002 : CountablyCompactSpace (sp14) :=
  propLogic16 _ («conditional_rule.open-extension-countably-compact» (X := (sp37)))
private theorem fact1003 : CountablyCompactSpace (sp3) :=
  propLogic67 _ _ fact1002 («conditional_rule.closed-extension-countably-compact» (X := (sp14)))
private theorem fact1004 : ¬(FirstCountableTopology (sp3)) :=
  propLogic85 _ _ fact171 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1005 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic42 _ _ _ fact1003 fact1004 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp3)))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic42 _ _ _ fact1001 fact1005 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp3)))
private theorem fact1007 : ¬(Finite (sp3)) :=
  propLogic85 _ _ fact169 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1008 : Countable (sp3) :=
  propLogic67 _ _ fact170 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1009 : ¬(SecondCountableTopology (sp3)) :=
  propLogic85 _ _ fact172 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1010 : BaireSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1011 : T0Space (sp3) :=
  propLogic67 _ _ fact174 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1012 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact570 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(T1Space (sp5)) :=
  propLogic38 _ _ _ Shared03.fact573 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact563 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : ¬(T2Space (sp5)) :=
  propLogic38 _ _ _ Shared03.fact575 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact552 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1017 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact576 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1018 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact569 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic38 _ _ _ Shared03.fact526 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1020 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact565 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1021 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h2080 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2081 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic38 _ _ _ Shared03.fact19 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1022 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic40 _ _ _ fact1021 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1023 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h2086 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2087 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic38 _ _ _ Shared03.fact18 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1024 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic40 _ _ _ fact1023 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic39 _ _ _ Shared00.fact624 Shared03.fact547 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : ¬(CompactSpace (sp5)) :=
  propLogic40 _ _ _ Shared00.fact621 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : LocallyCompactSpace (sp5) :=
  propLogic39 _ _ _ Shared00.fact628 Shared03.fact564 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : PrespectralSpace (sp5) :=
  propLogic39 _ _ _ Shared00.fact622 Shared03.fact544 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic40 _ _ _ Shared00.fact620 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic40 _ _ _ Shared00.fact630 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact583 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : ¬(Finite (sp5)) :=
  propLogic38 _ _ _ Shared03.fact555 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : ¬(Countable (sp5)) :=
  propLogic38 _ _ _ Shared03.fact550 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : FirstCountableTopology (sp5) :=
  propLogic39 _ _ _ fact222 Shared03.fact559 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : ¬(SecondCountableTopology (sp5)) :=
  propLogic38 _ _ _ Shared03.fact567 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1036 : BaireSpace (sp5) :=
  propLogic39 _ _ _ Shared00.fact618 Shared03.fact534 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1037 : T0Space (sp5) :=
  propLogic39 _ _ _ Shared00.fact632 Shared03.fact571 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1038 : TopologyByExample.TDSpace (sp24) :=
  propLogic18 _ _ _ Shared00.fact314 Shared02.fact701 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1039 : ¬(T1Space (sp24)) :=
  propLogic14 _ _ _ Shared02.fact704 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic14 _ _ _ Shared02.fact689 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1041 : ¬(T2Space (sp24)) :=
  propLogic14 _ _ _ Shared02.fact706 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1042 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic14 _ _ _ Shared02.fact684 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1043 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic14 _ _ _ Shared02.fact707 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic14 _ _ _ Shared02.fact699 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1048 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1049 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic18 _ _ _ Shared00.fact328 Shared02.fact681 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1050 : ¬(CompactSpace (sp24)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1051 : LocallyCompactSpace (sp24) :=
  propLogic18 _ _ _ Shared00.fact326 Shared02.fact690 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1052 : PrespectralSpace (sp24) :=
  propLogic18 _ _ _ Shared00.fact327 Shared02.fact677 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1053 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic14 _ _ _ Shared02.fact672 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic14 _ _ _ Shared02.fact708 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1056 : ¬(Finite (sp24)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1057 : ¬(Countable (sp24)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1058 : FirstCountableTopology (sp24) :=
  propLogic18 _ _ _ Shared00.fact334 Shared02.fact687 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1059 : ¬(SecondCountableTopology (sp24)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1060 : BaireSpace (sp24) :=
  propLogic18 _ _ _ Shared00.fact318 Shared02.fact670 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1061 : T0Space (sp24) :=
  propLogic18 _ _ _ Shared00.fact339 Shared02.fact702 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1062 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic15 _ _ fact199 («conditional_rule.closed-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1063 : Nonempty (sp61) := by
  have h2169 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2169
  have h2170 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2170
  have h2168 : Nonempty (sp61) := inferInstance
  exact h2168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1064 : Nonempty (sp18) := by
  have h2171 : Nonempty (sp61) := condition1063
  let : Nonempty (sp61) := h2171
  have h2167 : Nonempty (sp18) := inferInstance
  exact h2167
private theorem fact1065 : ¬(T1Space (sp4)) :=
  have _h2172 : Nonempty (sp18) := condition1064
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2175 : Nonempty (sp18) := condition1064
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact1067 : ¬(T2Space (sp4)) :=
  have _h2178 : Nonempty (sp18) := condition1064
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact1068 : TopologyByExample.DSpace (sp4) :=
  propLogic19 _ _ fact203 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1069 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic15 _ _ fact204 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1070 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic15 _ _ fact205 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1071 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic12 _ _ fact206 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1072 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic24 _ _ _ fact207 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1073 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic15 _ _ fact208 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1074 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic15 _ _ fact209 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1075 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic19 _ _ fact210 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1076 : ¬(CompactSpace (sp4)) :=
  propLogic15 _ _ fact211 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1077 : LocallyCompactSpace (sp4) :=
  propLogic19 _ _ fact212 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1078 : PrespectralSpace (sp4) :=
  propLogic19 _ _ fact213 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1079 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic15 _ _ fact214 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1080 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic15 _ _ fact215 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1081 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2207 : Nonempty (sp18) := condition1064
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1082 : ¬(Finite (sp4)) :=
  propLogic15 _ _ fact217 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1083 : ¬(Countable (sp4)) :=
  propLogic15 _ _ fact221 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1084 : FirstCountableTopology (sp4) :=
  propLogic19 _ _ fact223 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1085 : ¬(SecondCountableTopology (sp4)) :=
  propLogic15 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1086 : BaireSpace (sp4) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1087 : T0Space (sp4) :=
  propLogic19 _ _ fact227 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1088 : TopologyByExample.TDSpace (sp22) :=
  propLogic19 _ _ fact228 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1089 : Nonempty (sp48) := by
  have h2225 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2225
  have h2224 : Nonempty (sp48) := inferInstance
  exact h2224
private theorem fact1090 : ¬(T1Space (sp22)) :=
  have _h2226 : Nonempty (sp48) := condition1089
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1091 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2229 : Nonempty (sp48) := condition1089
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1092 : ¬(T2Space (sp22)) :=
  have _h2232 : Nonempty (sp48) := condition1089
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1093 : TopologyByExample.DSpace (sp22) :=
  propLogic19 _ _ fact232 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1094 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic15 _ _ fact233 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1095 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic15 _ _ fact234 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic12 _ _ fact235 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic24 _ _ _ fact236 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic15 _ _ fact237 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic15 _ _ fact238 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1100 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic19 _ _ fact239 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1101 : ¬(CompactSpace (sp22)) :=
  propLogic15 _ _ fact240 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1102 : LocallyCompactSpace (sp22) :=
  propLogic19 _ _ fact241 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1103 : PrespectralSpace (sp22) :=
  propLogic19 _ _ fact242 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1104 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic15 _ _ fact243 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1105 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic15 _ _ fact244 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1106 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2261 : Nonempty (sp48) := condition1089
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1107 : ¬(Finite (sp22)) :=
  propLogic15 _ _ fact246 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1108 : ¬(Countable (sp22)) :=
  propLogic15 _ _ fact247 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1109 : FirstCountableTopology (sp22) :=
  propLogic19 _ _ fact248 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1110 : ¬(SecondCountableTopology (sp22)) :=
  propLogic15 _ _ fact249 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1111 : BaireSpace (sp22) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1112 : T0Space (sp22) :=
  propLogic19 _ _ fact251 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1113 : TopologyByExample.TDSpace (sp61) :=
  propLogic37 _ _ _ Shared00.fact314 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1114 : T1Space (sp61) :=
  propLogic37 _ _ _ Shared00.fact309 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1115 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2280 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2281 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1116 : ¬(T2Space (sp61)) :=
  have _h2284 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2285 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic38 _ _ _ Shared03.fact38 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1117 : TopologyByExample.SoberSpace (sp61) :=
  propLogic37 _ _ _ Shared00.fact338 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1118 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic4 _ _ fact1117 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact1119 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h2292 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2293 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic38 _ _ _ Shared03.fact17 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1120 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h2296 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2297 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic79 _ _ _ _ _ Shared03.fact35 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2300 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2301 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic38 _ _ _ Shared03.fact15 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1122 : ¬(Finite (sp61)) :=
  have _h2304 : Nonempty TopologyByExample.OmegaOne := condition218
  have _h2305 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition219
  propLogic38 _ _ _ Shared03.fact30 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1123 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact570 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : ¬(T1Space (sp28)) :=
  propLogic14 _ _ _ Shared03.fact573 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact563 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : ¬(T2Space (sp28)) :=
  propLogic14 _ _ _ Shared03.fact575 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1127 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact552 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact576 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1129 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact569 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic11 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic11 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic11 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic11 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic18 _ _ _ Shared00.fact328 Shared03.fact547 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1135 : ¬(CompactSpace (sp28)) :=
  propLogic11 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1136 : LocallyCompactSpace (sp28) :=
  propLogic18 _ _ _ Shared00.fact326 Shared03.fact564 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1137 : PrespectralSpace (sp28) :=
  propLogic18 _ _ _ Shared00.fact327 Shared03.fact544 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1138 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic18 _ _ _ Shared00.fact320 Shared03.fact539 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic11 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic14 _ _ _ Shared03.fact583 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1141 : ¬(Finite (sp28)) :=
  propLogic11 _ _ _ Shared00.fact333 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1142 : ¬(Countable (sp28)) :=
  propLogic11 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1143 : FirstCountableTopology (sp28) :=
  propLogic18 _ _ _ Shared00.fact334 Shared03.fact559 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1144 : ¬(SecondCountableTopology (sp28)) :=
  propLogic11 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1145 : BaireSpace (sp28) :=
  propLogic18 _ _ _ Shared00.fact318 Shared03.fact534 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1146 : T0Space (sp28) :=
  propLogic18 _ _ _ Shared00.fact339 Shared03.fact571 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1147 : TopologyByExample.TDSpace (sp58) :=
  propLogic39 _ _ _ Shared00.fact314 Shared02.fact700 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1148 : ¬(T1Space (sp58)) :=
  propLogic38 _ _ _ Shared03.fact572 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact562 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1150 : ¬(T2Space (sp58)) :=
  propLogic38 _ _ _ Shared03.fact574 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1151 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact551 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1152 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact561 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1153 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact568 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1154 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic40 _ _ _ Shared00.fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact553 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic40 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic40 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1158 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic39 _ _ _ Shared00.fact328 Shared03.fact546 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1159 : ¬(CompactSpace (sp58)) :=
  propLogic40 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1160 : LocallyCompactSpace (sp58) :=
  propLogic39 _ _ _ Shared00.fact326 Shared03.fact545 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1161 : PrespectralSpace (sp58) :=
  propLogic39 _ _ _ Shared00.fact327 Shared03.fact542 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1162 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic39 _ _ _ Shared00.fact320 Shared00.fact152 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic40 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact582 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1165 : ¬(Finite (sp58)) :=
  propLogic38 _ _ _ Shared03.fact554 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1166 : ¬(Countable (sp58)) :=
  propLogic38 _ _ _ Shared03.fact549 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1167 : FirstCountableTopology (sp58) :=
  propLogic39 _ _ _ Shared00.fact334 Shared03.fact556 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1168 : ¬(SecondCountableTopology (sp58)) :=
  propLogic38 _ _ _ Shared03.fact566 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1169 : BaireSpace (sp58) :=
  propLogic39 _ _ _ Shared00.fact318 Shared03.fact530 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1170 : T0Space (sp58) :=
  propLogic39 _ _ _ Shared00.fact339 Shared03.fact560 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1171 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic15 _ _ fact300 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1172 : Nonempty (sp50) := by
  have h2407 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2407
  have h2406 : Nonempty (sp50) := inferInstance
  exact h2406
private theorem fact1173 : ¬(T1Space (sp23)) :=
  have _h2408 : Nonempty (sp50) := condition1172
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2411 : Nonempty (sp50) := condition1172
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1175 : ¬(T2Space (sp23)) :=
  have _h2414 : Nonempty (sp50) := condition1172
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1176 : TopologyByExample.DSpace (sp23) :=
  propLogic19 _ _ fact304 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic15 _ _ fact305 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1178 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic15 _ _ fact306 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1179 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic12 _ _ fact307 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1180 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic24 _ _ _ fact308 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1181 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic15 _ _ fact309 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1182 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic15 _ _ fact310 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1183 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic19 _ _ fact311 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1184 : ¬(CompactSpace (sp23)) :=
  propLogic15 _ _ fact312 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1185 : LocallyCompactSpace (sp23) :=
  propLogic19 _ _ fact313 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1186 : PrespectralSpace (sp23) :=
  propLogic19 _ _ fact314 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1187 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic19 _ _ fact315 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1188 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic15 _ _ fact316 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1189 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2443 : Nonempty (sp50) := condition1172
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1190 : ¬(Finite (sp23)) :=
  propLogic15 _ _ fact318 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1191 : ¬(Countable (sp23)) :=
  propLogic15 _ _ fact319 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1192 : FirstCountableTopology (sp23) :=
  propLogic19 _ _ fact320 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1193 : ¬(SecondCountableTopology (sp23)) :=
  propLogic15 _ _ fact321 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1194 : BaireSpace (sp23) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1195 : T0Space (sp23) :=
  propLogic19 _ _ fact323 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1196 : TopologyByExample.TDSpace (sp54) :=
  propLogic19 _ _ fact348 («conditional_rule.closed-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1197 : Nonempty (sp68) := by
  have h2461 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2461
  have h2460 : Nonempty (sp68) := inferInstance
  exact h2460
private theorem fact1198 : ¬(T1Space (sp54)) :=
  have _h2462 : Nonempty (sp68) := condition1197
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1199 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2465 : Nonempty (sp68) := condition1197
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1200 : ¬(T2Space (sp54)) :=
  have _h2468 : Nonempty (sp68) := condition1197
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1201 : TopologyByExample.DSpace (sp54) :=
  propLogic19 _ _ fact352 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1202 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic15 _ _ fact353 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1203 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic15 _ _ fact354 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic12 _ _ fact355 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1205 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic24 _ _ _ fact356 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic15 _ _ fact357 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1207 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic15 _ _ fact358 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1208 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic19 _ _ fact359 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1209 : ¬(CompactSpace (sp54)) :=
  propLogic15 _ _ fact360 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1210 : LocallyCompactSpace (sp54) :=
  propLogic19 _ _ fact361 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1211 : PrespectralSpace (sp54) :=
  propLogic19 _ _ fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1212 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic19 _ _ fact363 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1213 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic15 _ _ fact364 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1214 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2497 : Nonempty (sp68) := condition1197
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1215 : ¬(Finite (sp54)) :=
  propLogic15 _ _ fact366 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1216 : ¬(Countable (sp54)) :=
  propLogic15 _ _ fact367 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1217 : FirstCountableTopology (sp54) :=
  propLogic19 _ _ fact368 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1218 : ¬(SecondCountableTopology (sp54)) :=
  propLogic15 _ _ fact369 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1219 : BaireSpace (sp54) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1220 : T0Space (sp54) :=
  propLogic19 _ _ fact371 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1221 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1222 : ¬(T1Space (sp63)) :=
  propLogic38 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1223 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic38 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1224 : ¬(T2Space (sp63)) :=
  propLogic38 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1225 : TopologyByExample.DSpace (sp63) :=
  propLogic39 _ _ _ Shared00.fact332 Shared03.fact531 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1226 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic39 _ _ _ Shared00.fact340 Shared03.fact533 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1227 : TopologyByExample.SoberSpace (sp63) :=
  propLogic39 _ _ _ Shared00.fact338 Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1228 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic38 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1229 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic40 _ _ _ Shared00.fact336 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1230 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic40 _ _ _ Shared00.fact316 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1231 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic40 _ _ _ Shared00.fact315 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1232 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic39 _ _ _ Shared00.fact328 Shared03.fact119 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1233 : ¬(CompactSpace (sp63)) :=
  propLogic40 _ _ _ Shared00.fact321 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1234 : LocallyCompactSpace (sp63) :=
  propLogic39 _ _ _ Shared00.fact326 Shared03.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1235 : PrespectralSpace (sp63) :=
  propLogic39 _ _ _ Shared00.fact327 Shared03.fact543 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1236 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic39 _ _ _ Shared00.fact320 Shared02.fact1042 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1237 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic40 _ _ _ Shared00.fact335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1238 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic38 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1239 : ¬(Finite (sp63)) :=
  propLogic38 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1240 : ¬(Countable (sp63)) :=
  propLogic40 _ _ _ Shared00.fact331 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1241 : FirstCountableTopology (sp63) :=
  propLogic39 _ _ _ Shared00.fact334 Shared03.fact558 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1242 : ¬(SecondCountableTopology (sp63)) :=
  propLogic40 _ _ _ Shared00.fact337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1243 : BaireSpace (sp63) :=
  propLogic39 _ _ _ Shared00.fact318 Shared00.fact273 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1244 : T0Space (sp63) :=
  propLogic39 _ _ _ Shared00.fact339 Shared03.fact167 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1245 : TopologyByExample.TDSpace (sp32) :=
  propLogic19 _ _ fact1147 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1246 : Nonempty (sp58) := by
  have h2563 : Nonempty TopologyByExample.OmegaOne := condition218
  let : Nonempty TopologyByExample.OmegaOne := h2563
  have h2562 : Nonempty (sp58) := inferInstance
  exact h2562
private theorem fact1247 : ¬(T1Space (sp32)) :=
  have _h2564 : Nonempty (sp58) := condition1246
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1248 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2567 : Nonempty (sp58) := condition1246
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1249 : ¬(T2Space (sp32)) :=
  have _h2570 : Nonempty (sp58) := condition1246
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1250 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic15 _ _ fact1151 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1251 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic15 _ _ fact1152 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1252 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic15 _ _ fact1153 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic15 _ _ fact1154 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1254 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic15 _ _ fact1155 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic15 _ _ fact1156 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic15 _ _ fact1157 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1257 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic19 _ _ fact1158 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1258 : CompactSpace (sp32) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1259 : LocallyCompactSpace (sp32) :=
  propLogic19 _ _ fact1160 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1260 : PrespectralSpace (sp32) :=
  propLogic19 _ _ fact1161 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1261 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic19 _ _ fact1162 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic15 _ _ fact1163 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1263 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2599 : Nonempty (sp58) := condition1246
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1264 : ¬(Finite (sp32)) :=
  propLogic15 _ _ fact1165 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1265 : ¬(Countable (sp32)) :=
  propLogic15 _ _ fact1166 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1266 : FirstCountableTopology (sp32) :=
  propLogic19 _ _ fact1167 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1267 : ¬(SecondCountableTopology (sp32)) :=
  propLogic15 _ _ fact1168 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1268 : BaireSpace (sp32) :=
  propLogic19 _ _ fact1169 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1269 : T0Space (sp32) :=
  propLogic19 _ _ fact1170 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1270 : TopologyByExample.TDSpace (sp66) :=
  propLogic19 _ _ Shared00.fact314 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OmegaOne)))
private theorem fact1271 : ¬(T1Space (sp66)) :=
  have _h2616 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2619 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1273 : ¬(T2Space (sp66)) :=
  have _h2622 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact1274 : TopologyByExample.DSpace (sp66) :=
  propLogic19 _ _ Shared00.fact332 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1275 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic19 _ _ Shared00.fact340 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact1276 : TopologyByExample.SoberSpace (sp66) :=
  propLogic19 _ _ Shared00.fact338 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic15 _ _ Shared00.fact313 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OmegaOne)))
private theorem fact1278 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic15 _ _ Shared00.fact336 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact1279 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic15 _ _ Shared00.fact316 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1280 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic15 _ _ Shared00.fact315 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1281 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic19 _ _ Shared00.fact328 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1282 : CompactSpace (sp66) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1283 : LocallyCompactSpace (sp66) :=
  propLogic19 _ _ Shared00.fact326 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1284 : PrespectralSpace (sp66) :=
  propLogic19 _ _ Shared00.fact327 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact1285 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic19 _ _ Shared00.fact320 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact1286 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic15 _ _ Shared00.fact335 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact1287 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2651 : Nonempty TopologyByExample.OmegaOne := condition218
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact1288 : ¬(Finite (sp66)) :=
  propLogic15 _ _ Shared00.fact333 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1289 : ¬(Countable (sp66)) :=
  propLogic15 _ _ Shared00.fact331 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1290 : FirstCountableTopology (sp66) :=
  propLogic19 _ _ Shared00.fact334 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1291 : ¬(SecondCountableTopology (sp66)) :=
  propLogic15 _ _ Shared00.fact337 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1292 : BaireSpace (sp66) :=
  propLogic19 _ _ Shared00.fact318 («conditional_rule.open-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact1293 : T0Space (sp66) :=
  propLogic19 _ _ Shared00.fact339 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact1294 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic15 _ _ fact422 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1295 : ¬(T1Space (sp16)) :=
  have _h2668 : Nonempty (sp42) := condition461
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2671 : Nonempty (sp42) := condition461
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1297 : ¬(T2Space (sp16)) :=
  have _h2674 : Nonempty (sp42) := condition461
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1298 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic15 _ _ fact430 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1299 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic15 _ _ fact432 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1300 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic15 _ _ fact434 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1301 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic12 _ _ fact435 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1302 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic24 _ _ _ fact436 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1303 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic15 _ _ fact437 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1304 : TopologyByExample.CSpace (sp16) :=
  propLogic19 _ _ fact439 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1305 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic19 _ _ fact441 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1306 : ¬(CompactSpace (sp16)) :=
  propLogic15 _ _ fact442 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1307 : LocallyCompactSpace (sp16) :=
  propLogic19 _ _ fact444 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1308 : ¬(PrespectralSpace (sp16)) :=
  propLogic15 _ _ fact445 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1309 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic19 _ _ fact446 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1310 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic15 _ _ fact447 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1311 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2703 : Nonempty (sp42) := condition461
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1312 : ¬(Finite (sp16)) :=
  propLogic15 _ _ fact451 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1313 : ¬(Countable (sp16)) :=
  propLogic15 _ _ fact452 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1314 : FirstCountableTopology (sp16) :=
  propLogic19 _ _ fact454 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1315 : SecondCountableTopology (sp16) :=
  propLogic19 _ _ fact456 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1316 : BaireSpace (sp16) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1317 : T0Space (sp16) :=
  propLogic19 _ _ fact458 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1318 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic40 _ _ _ Shared01.fact1148 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1319 : ¬(T1Space (sp34)) :=
  propLogic38 _ _ _ fact424 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic38 _ _ _ fact426 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1321 : ¬(T2Space (sp34)) :=
  propLogic38 _ _ _ fact428 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1322 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic38 _ _ _ fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1324 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic38 _ _ _ fact433 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic40 _ _ _ Shared01.fact1135 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic38 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic40 _ _ _ Shared01.fact1137 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1328 : TopologyByExample.CSpace (sp34) :=
  propLogic39 _ _ _ Shared01.fact1138 fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1329 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic39 _ _ _ Shared01.fact1146 fact440 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1330 : CompactSpace (sp34) :=
  propLogic39 _ _ _ Shared01.fact1145 fact537 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1331 : LocallyCompactSpace (sp34) :=
  propLogic39 _ _ _ Shared01.fact1139 fact443 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1332 : ¬(PrespectralSpace (sp34)) :=
  propLogic40 _ _ _ Shared01.fact1136 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1333 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic39 _ _ _ Shared01.fact1144 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1334 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic40 _ _ _ Shared01.fact1152 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic38 _ _ _ fact448 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1336 : ¬(Finite (sp34)) :=
  propLogic38 _ _ _ fact450 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1337 : ¬(Countable (sp34)) :=
  propLogic40 _ _ _ Shared01.fact1134 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1338 : FirstCountableTopology (sp34) :=
  propLogic39 _ _ _ Shared01.fact1147 fact453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1339 : SecondCountableTopology (sp34) :=
  propLogic39 _ _ _ Shared01.fact1133 fact455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1340 : BaireSpace (sp64) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.NatUpperSpace)))
private theorem fact1341 : BaireSpace (sp34) :=
  propLogic39 _ _ _ Shared01.fact1143 fact1340 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1342 : T0Space (sp34) :=
  propLogic39 _ _ _ Shared01.fact1132 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp64)))
private theorem fact1343 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic40 _ _ _ Shared03.fact491 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1344 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic38 _ _ _ fact1343 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1345 : ¬(T1Space (sp8)) :=
  propLogic40 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1346 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic40 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1347 : ¬(T2Space (sp8)) :=
  propLogic40 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1348 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1349 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic38 _ _ _ fact1348 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1350 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic38 _ _ _ fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1351 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic38 _ _ _ fact1350 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1352 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic38 _ _ _ fact433 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1353 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic38 _ _ _ fact1352 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1354 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic40 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1355 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic38 _ _ _ fact1354 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1356 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic38 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1357 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic38 _ _ _ fact1356 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1358 : TopologyByExample.BSpace (sp38) :=
  propLogic39 _ _ _ Shared03.fact478 fact498 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1359 : TopologyByExample.BSpace (sp8) :=
  propLogic39 _ _ _ Shared03.fact947 fact1358 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1360 : TopologyByExample.CSpace (sp38) :=
  propLogic39 _ _ _ Shared03.fact479 fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1361 : TopologyByExample.CSpace (sp8) :=
  propLogic39 _ _ _ Shared03.fact949 fact1360 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1362 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic39 _ _ _ Shared03.fact488 fact440 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1363 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic39 _ _ _ Shared03.fact960 fact1362 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1364 : ¬(CompactSpace (sp8)) :=
  propLogic40 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1365 : LocallyCompactSpace (sp38) :=
  propLogic39 _ _ _ Shared03.fact480 fact443 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1366 : LocallyCompactSpace (sp8) :=
  propLogic39 _ _ _ Shared03.fact959 fact1365 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1367 : PrespectralSpace (sp38) :=
  propLogic39 _ _ _ Shared03.fact487 fact508 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1368 : PrespectralSpace (sp8) :=
  propLogic39 _ _ _ Shared03.fact957 fact1367 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1369 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic39 _ _ _ Shared03.fact485 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1370 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic39 _ _ _ Shared03.fact951 fact1369 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1371 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic40 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1372 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic40 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1373 : ¬(Finite (sp8)) :=
  propLogic40 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1374 : ¬(Countable (sp38)) :=
  propLogic40 _ _ _ Shared03.fact476 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1375 : ¬(Countable (sp8)) :=
  propLogic38 _ _ _ fact1374 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1376 : FirstCountableTopology (sp38) :=
  propLogic39 _ _ _ Shared03.fact490 fact453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1377 : FirstCountableTopology (sp8) :=
  propLogic39 _ _ _ Shared03.fact965 fact1376 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1378 : SecondCountableTopology (sp38) :=
  propLogic39 _ _ _ Shared03.fact475 fact455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1379 : SecondCountableTopology (sp8) :=
  propLogic39 _ _ _ Shared03.fact977 fact1378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1380 : BaireSpace (sp38) :=
  propLogic39 _ _ _ Shared03.fact484 fact1340 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1381 : BaireSpace (sp8) :=
  propLogic39 _ _ _ Shared02.fact318 fact1380 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1382 : T0Space (sp38) :=
  propLogic39 _ _ _ Shared03.fact474 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1383 : T0Space (sp8) :=
  propLogic39 _ _ _ Shared03.fact981 fact1382 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1384 : ¬(T1Space (sp38)) :=
  propLogic38 _ _ _ fact424 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1385 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic38 _ _ _ fact426 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1386 : ¬(T2Space (sp38)) :=
  propLogic38 _ _ _ fact428 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1387 : CompactSpace (sp38) :=
  propLogic39 _ _ _ Shared03.fact486 fact537 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1388 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic40 _ _ _ Shared03.fact495 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1389 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic38 _ _ _ fact448 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1390 : ¬(Finite (sp38)) :=
  propLogic38 _ _ _ fact450 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp64)))
private theorem fact1391 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic15 _ _ fact551 («conditional_rule.closed-extension-t-d» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1392 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2869 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2869
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1393 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2868 : Nonempty (CofiniteTopology ℕ) := condition748
  let : Nonempty (CofiniteTopology ℕ) := h2868
  have h2870 : Nonempty TopologyByExample.NatTopScottSpace := condition1392
  let : Nonempty TopologyByExample.NatTopScottSpace := h2870
  have h2867 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2867
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1394 : Nonempty (sp7) := by
  have h2871 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1393
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2871
  have h2866 : Nonempty (sp7) := inferInstance
  exact h2866
private theorem fact1395 : ¬(T1Space (sp1)) :=
  have _h2872 : Nonempty (sp7) := condition1394
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact1396 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h2875 : Nonempty (sp7) := condition1394
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp7)))
private theorem fact1397 : ¬(T2Space (sp1)) :=
  have _h2878 : Nonempty (sp7) := condition1394
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact1398 : TopologyByExample.DSpace (sp1) :=
  propLogic19 _ _ fact555 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1399 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic15 _ _ fact556 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1400 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic15 _ _ fact557 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic12 _ _ fact558 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1402 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic24 _ _ _ fact559 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic15 _ _ fact560 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic15 _ _ fact561 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1405 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic19 _ _ fact562 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1406 : ¬(CompactSpace (sp1)) :=
  propLogic15 _ _ fact563 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1407 : LocallyCompactSpace (sp1) :=
  propLogic19 _ _ fact564 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1408 : PrespectralSpace (sp1) :=
  propLogic19 _ _ fact565 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1409 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic15 _ _ fact566 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic15 _ _ fact567 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h2907 : Nonempty (sp7) := condition1394
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact1412 : ¬(Finite (sp1)) :=
  propLogic15 _ _ fact569 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1413 : Countable (sp1) :=
  propLogic19 _ _ fact570 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1414 : FirstCountableTopology (sp1) :=
  propLogic19 _ _ fact571 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1415 : SecondCountableTopology (sp1) :=
  propLogic19 _ _ fact572 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1416 : BaireSpace (sp1) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1417 : T0Space (sp1) :=
  propLogic19 _ _ fact574 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1418 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic11 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1419 : ¬(T1Space (sp27)) :=
  propLogic11 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic11 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1421 : ¬(T2Space (sp27)) :=
  propLogic11 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1422 : TopologyByExample.DSpace (sp27) :=
  propLogic18 _ _ _ Shared03.fact531 Shared02.fact830 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1423 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic18 _ _ _ Shared03.fact533 Shared02.fact840 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1424 : TopologyByExample.SoberSpace (sp27) :=
  propLogic18 _ _ _ Shared03.fact532 Shared02.fact836 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic11 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1426 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic18 _ _ _ Shared02.fact1053 Shared02.fact834 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1427 : TopologyByExample.BSpace (sp27) :=
  propLogic18 _ _ _ Shared03.fact116 Shared02.fact825 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1428 : TopologyByExample.CSpace (sp27) :=
  propLogic18 _ _ _ Shared03.fact117 Shared02.fact827 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1429 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic18 _ _ _ Shared03.fact119 Shared03.fact1011 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1430 : ¬(CompactSpace (sp27)) :=
  propLogic14 _ _ _ Shared03.fact1005 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1431 : LocallyCompactSpace (sp27) :=
  propLogic18 _ _ _ Shared03.fact118 Shared03.fact1024 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1432 : PrespectralSpace (sp27) :=
  propLogic18 _ _ _ Shared03.fact543 Shared02.fact829 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1433 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic14 _ _ _ Shared03.fact1002 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic14 _ _ _ Shared03.fact1027 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic11 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1436 : ¬(Finite (sp27)) :=
  propLogic11 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1437 : Countable (sp27) :=
  propLogic18 _ _ _ Shared03.fact127 Shared03.fact1015 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1438 : FirstCountableTopology (sp27) :=
  propLogic18 _ _ _ Shared03.fact558 Shared02.fact832 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1439 : SecondCountableTopology (sp27) :=
  propLogic18 _ _ _ Shared03.fact557 Shared02.fact835 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1440 : BaireSpace (sp27) :=
  propLogic18 _ _ _ Shared00.fact273 Shared02.fact826 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1441 : T0Space (sp27) :=
  propLogic18 _ _ _ Shared03.fact167 Shared03.fact1038 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact1442 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic15 _ _ fact647 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1443 : Nonempty (sp35) := by
  have h2973 : Nonempty TopologyByExample.NatTopScottSpace := condition1392
  let : Nonempty TopologyByExample.NatTopScottSpace := h2973
  have h2972 : Nonempty (sp35) := inferInstance
  exact h2972
private theorem fact1444 : ¬(T1Space (sp10)) :=
  have _h2974 : Nonempty (sp35) := condition1443
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1445 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2977 : Nonempty (sp35) := condition1443
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1446 : ¬(T2Space (sp10)) :=
  have _h2980 : Nonempty (sp35) := condition1443
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1447 : TopologyByExample.DSpace (sp10) :=
  propLogic19 _ _ fact651 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1448 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic15 _ _ fact652 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1449 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic15 _ _ fact653 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1450 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic12 _ _ fact654 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1451 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic24 _ _ _ fact655 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1452 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic15 _ _ fact656 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1453 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic15 _ _ fact657 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1454 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic19 _ _ fact658 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1455 : CompactSpace (sp10) :=
  propLogic19 _ _ fact659 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1456 : LocallyCompactSpace (sp10) :=
  propLogic19 _ _ fact660 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1457 : PrespectralSpace (sp10) :=
  propLogic19 _ _ fact661 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1458 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic15 _ _ fact662 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1459 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic15 _ _ fact663 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1460 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h3009 : Nonempty (sp35) := condition1443
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1461 : ¬(Finite (sp10)) :=
  propLogic15 _ _ fact665 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1462 : Countable (sp10) :=
  propLogic19 _ _ fact666 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1463 : FirstCountableTopology (sp10) :=
  propLogic19 _ _ fact667 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1464 : SecondCountableTopology (sp10) :=
  propLogic19 _ _ fact668 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1465 : BaireSpace (sp10) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1466 : T0Space (sp10) :=
  propLogic19 _ _ fact670 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic38 _ _ _ Shared03.fact1089 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1468 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic39 _ _ _ Shared03.fact1072 Shared03.fact1111 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1469 : TopologyByExample.BSpace (sp30) :=
  propLogic39 _ _ _ Shared01.fact265 Shared03.fact1092 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1470 : TopologyByExample.CSpace (sp30) :=
  propLogic39 _ _ _ Shared01.fact267 Shared03.fact1096 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1471 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic39 _ _ _ Shared03.fact1055 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1472 : CompactSpace (sp30) :=
  propLogic39 _ _ _ Shared01.fact270 Shared03.fact193 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1473 : LocallyCompactSpace (sp30) :=
  propLogic39 _ _ _ Shared03.fact1054 Shared03.fact229 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1474 : PrespectralSpace (sp30) :=
  propLogic39 _ _ _ Shared03.fact1051 Shared03.fact1100 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1475 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact234 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1476 : ¬(Finite (sp30)) :=
  propLogic40 _ _ _ Shared03.fact1061 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1477 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic11 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1478 : ¬(T1Space (sp11)) :=
  propLogic11 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic11 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1480 : ¬(T2Space (sp11)) :=
  propLogic11 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1481 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1482 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic14 _ _ _ fact1481 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1483 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic38 _ _ _ fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1484 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic14 _ _ _ fact1483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1485 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic38 _ _ _ fact433 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1486 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic14 _ _ _ fact1485 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1487 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic11 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1488 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic38 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1489 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic14 _ _ _ fact1488 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1490 : TopologyByExample.BSpace (sp43) :=
  propLogic39 _ _ _ Shared03.fact947 fact498 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1491 : TopologyByExample.BSpace (sp11) :=
  propLogic18 _ _ _ Shared03.fact116 fact1490 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1492 : TopologyByExample.CSpace (sp43) :=
  propLogic39 _ _ _ Shared03.fact949 fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1493 : TopologyByExample.CSpace (sp11) :=
  propLogic18 _ _ _ Shared03.fact117 fact1492 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1494 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic39 _ _ _ Shared03.fact960 fact440 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1495 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic18 _ _ _ Shared03.fact119 fact1494 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1496 : ¬(CompactSpace (sp43)) :=
  propLogic40 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1497 : ¬(CompactSpace (sp11)) :=
  propLogic14 _ _ _ fact1496 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1498 : LocallyCompactSpace (sp43) :=
  propLogic39 _ _ _ Shared03.fact959 fact443 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1499 : LocallyCompactSpace (sp11) :=
  propLogic18 _ _ _ Shared03.fact118 fact1498 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1500 : PrespectralSpace (sp43) :=
  propLogic39 _ _ _ Shared03.fact957 fact508 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1501 : PrespectralSpace (sp11) :=
  propLogic18 _ _ _ Shared03.fact543 fact1500 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1502 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic39 _ _ _ Shared03.fact951 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1503 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic18 _ _ _ Shared02.fact1042 fact1502 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1504 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic40 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1505 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ _ fact1504 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1506 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic11 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1507 : ¬(Finite (sp11)) :=
  propLogic11 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1508 : Countable (sp43) :=
  propLogic39 _ _ _ Shared03.fact976 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1509 : Countable (sp11) :=
  propLogic18 _ _ _ Shared03.fact127 fact1508 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1510 : FirstCountableTopology (sp43) :=
  propLogic39 _ _ _ Shared03.fact965 fact453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1511 : FirstCountableTopology (sp11) :=
  propLogic18 _ _ _ Shared03.fact558 fact1510 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1512 : SecondCountableTopology (sp43) :=
  propLogic39 _ _ _ Shared03.fact977 fact455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1513 : SecondCountableTopology (sp11) :=
  propLogic18 _ _ _ Shared03.fact557 fact1512 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1514 : BaireSpace (sp43) :=
  propLogic39 _ _ _ Shared02.fact318 fact1340 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1515 : BaireSpace (sp11) :=
  propLogic18 _ _ _ Shared00.fact273 fact1514 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1516 : T0Space (sp43) :=
  propLogic39 _ _ _ Shared03.fact981 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1517 : T0Space (sp11) :=
  propLogic18 _ _ _ Shared03.fact167 fact1516 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1518 : TopologyByExample.TDSpace (sp43) :=
  propLogic39 _ _ _ Shared02.fact338 fact696 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1519 : ¬(T1Space (sp43)) :=
  propLogic40 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1520 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic40 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1521 : ¬(T2Space (sp43)) :=
  propLogic40 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1522 : AlexandrovDiscrete (sp43) :=
  propLogic39 _ _ _ Shared03.fact946 fact705 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1523 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic40 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1524 : ¬(Finite (sp43)) :=
  propLogic40 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1525 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic15 _ _ fact724 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1526 : Nonempty (sp47) := by
  have h3143 : Nonempty TopologyByExample.NatTopScottSpace := condition1392
  let : Nonempty TopologyByExample.NatTopScottSpace := h3143
  have h3142 : Nonempty (sp47) := inferInstance
  exact h3142
private theorem fact1527 : ¬(T1Space (sp21)) :=
  have _h3144 : Nonempty (sp47) := condition1526
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1528 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3147 : Nonempty (sp47) := condition1526
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1529 : ¬(T2Space (sp21)) :=
  have _h3150 : Nonempty (sp47) := condition1526
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1530 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic15 _ _ fact728 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1531 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic15 _ _ fact729 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1532 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic15 _ _ fact730 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1533 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic12 _ _ fact731 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1534 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic24 _ _ _ fact732 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1535 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic15 _ _ fact733 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1536 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic15 _ _ fact734 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1537 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic19 _ _ fact735 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1538 : CompactSpace (sp21) :=
  propLogic19 _ _ fact736 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1539 : LocallyCompactSpace (sp21) :=
  propLogic19 _ _ fact737 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1540 : PrespectralSpace (sp21) :=
  propLogic19 _ _ fact738 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1541 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic19 _ _ fact739 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1542 : TopologicalSpace.NoetherianSpace (sp21) :=
  propLogic19 _ _ fact740 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3179 : Nonempty (sp47) := condition1526
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1544 : ¬(Finite (sp21)) :=
  propLogic15 _ _ fact742 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1545 : Countable (sp21) :=
  propLogic19 _ _ fact743 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1546 : FirstCountableTopology (sp21) :=
  propLogic19 _ _ fact744 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1547 : SecondCountableTopology (sp21) :=
  propLogic19 _ _ fact745 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1548 : BaireSpace (sp21) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1549 : T0Space (sp21) :=
  propLogic19 _ _ fact747 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1550 : TopologyByExample.TDSpace (sp51) :=
  propLogic19 _ _ Shared02.fact786 («conditional_rule.closed-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1551 : Nonempty (sp67) := by
  have h3197 : Nonempty (CofiniteTopology ℕ) := condition748
  let : Nonempty (CofiniteTopology ℕ) := h3197
  have h3198 : Nonempty TopologyByExample.NatUpperSpace := condition423
  let : Nonempty TopologyByExample.NatUpperSpace := h3198
  have h3196 : Nonempty (sp67) := inferInstance
  exact h3196
private theorem fact1552 : ¬(T1Space (sp51)) :=
  have _h3199 : Nonempty (sp67) := condition1551
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3202 : Nonempty (sp67) := condition1551
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1554 : ¬(T2Space (sp51)) :=
  have _h3205 : Nonempty (sp67) := condition1551
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1555 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic15 _ _ Shared02.fact779 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1556 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic15 _ _ Shared02.fact788 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1557 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic15 _ _ Shared02.fact785 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic12 _ _ Shared02.fact762 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1559 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic24 _ _ _ Shared02.fact783 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1560 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic15 _ _ Shared02.fact765 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1561 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic15 _ _ Shared02.fact767 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1562 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic19 _ _ Shared02.fact777 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1563 : CompactSpace (sp51) :=
  propLogic19 _ _ Shared02.fact772 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1564 : LocallyCompactSpace (sp51) :=
  propLogic19 _ _ Shared02.fact781 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1565 : PrespectralSpace (sp51) :=
  propLogic19 _ _ Shared02.fact774 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1566 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic19 _ _ Shared02.fact770 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1567 : TopologicalSpace.NoetherianSpace (sp51) :=
  propLogic19 _ _ Shared02.fact769 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3234 : Nonempty (sp67) := condition1551
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1569 : ¬(Finite (sp51)) :=
  propLogic15 _ _ fact753 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1570 : Countable (sp51) :=
  propLogic19 _ _ Shared02.fact778 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1571 : FirstCountableTopology (sp51) :=
  propLogic19 _ _ Shared02.fact780 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1572 : SecondCountableTopology (sp51) :=
  propLogic19 _ _ Shared02.fact784 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1573 : BaireSpace (sp51) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1574 : T0Space (sp51) :=
  propLogic19 _ _ Shared02.fact787 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1575 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic40 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1576 : ¬(T1Space (sp40)) :=
  propLogic40 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1577 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic40 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1578 : ¬(T2Space (sp40)) :=
  propLogic40 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1579 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1580 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic38 _ _ _ fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1581 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic38 _ _ _ fact433 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1582 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic40 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic38 _ _ _ fact129 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1584 : TopologyByExample.BSpace (sp40) :=
  propLogic39 _ _ _ Shared03.fact116 fact498 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1585 : TopologyByExample.CSpace (sp40) :=
  propLogic39 _ _ _ Shared03.fact117 fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic39 _ _ _ Shared03.fact119 fact440 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1587 : CompactSpace (sp40) :=
  propLogic39 _ _ _ Shared03.fact106 fact537 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1588 : LocallyCompactSpace (sp40) :=
  propLogic39 _ _ _ Shared03.fact118 fact443 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1589 : PrespectralSpace (sp40) :=
  propLogic39 _ _ _ Shared03.fact543 fact508 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1590 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic39 _ _ _ Shared02.fact1042 fact137 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1591 : TopologicalSpace.NoetherianSpace (sp40) :=
  propLogic39 _ _ _ Shared03.fact99 fact770 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1592 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic40 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1593 : ¬(Finite (sp40)) :=
  propLogic40 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1594 : Countable (sp40) :=
  propLogic39 _ _ _ Shared03.fact127 fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1595 : FirstCountableTopology (sp40) :=
  propLogic39 _ _ _ Shared03.fact558 fact453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1596 : SecondCountableTopology (sp40) :=
  propLogic39 _ _ _ Shared03.fact557 fact455 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1597 : BaireSpace (sp40) :=
  propLogic39 _ _ _ Shared00.fact273 fact1340 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
private theorem fact1598 : T0Space (sp40) :=
  propLogic39 _ _ _ Shared03.fact167 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp64)))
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
-- 00000000000101110000100: sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness295 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises295 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  Core.mk_realises 1107968 (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow295 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact275, realises295⟩
-- 10000000000101110000100: sum(omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness296 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises296 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  Core.mk_realises 1107969 (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow296 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact299, realises296⟩
-- 00001000000101110000100: sum(omega-one, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness297 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises297 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  Core.mk_realises 1107984 (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow297 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact323, realises297⟩
-- 10001000000101110000100: sum(omega-one, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness298 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises298 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  Core.mk_realises 1107985 (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow298 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact347, realises298⟩
-- 11001000000101110000100: sum(omega-one, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness299 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises299 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  Core.mk_realises 1107987 (dec_true fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow299 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)), inferInstance, fact371, realises299⟩
-- 00000000000111110000100: open-extension(sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness305 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact372, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises305 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  Core.mk_realises 1112064 (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_true fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow305 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact396, realises305⟩
-- 10000000000111110000100: open-extension(sum(omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness306 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact397, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises306 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  Core.mk_realises 1112065 (dec_true fact397) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow306 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact421, realises306⟩
-- 00000000001101010000110: sum(real-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness393 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact422, fact425, fact427, fact429, fact430, fact432, fact434, fact435, fact436, fact437, fact439, fact441, fact442, fact444, fact445, fact446, fact447, fact449, fact451, fact452, fact454, fact456, fact457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises393 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  Core.mk_realises 3189760 (dec_false fact422) (dec_false fact425) (dec_false fact427) (dec_false fact429) (dec_false fact430) (dec_false fact432) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact439) (dec_true fact441) (dec_false fact442) (dec_true fact444) (dec_false fact445) (dec_true fact446) (dec_false fact447) (dec_false fact449) (dec_false fact451) (dec_false fact452) (dec_true fact454) (dec_true fact456) (dec_false fact457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow393 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3189760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact458, realises393⟩
-- 00000000001111010000110: open-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness401 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact459, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises401 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  Core.mk_realises 3193856 (dec_false fact459) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_false fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_true fact482) (dec_false fact483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow401 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact484, realises401⟩
-- 00000000011101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness409 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact485, fact486, fact487, fact488, fact490, fact492, fact494, fact495, fact497, fact500, fact502, fact504, fact505, fact507, fact510, fact512, fact513, fact514, fact515, fact516, fact518, fact520, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises409 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  Core.mk_realises 3206656 (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact495) (dec_false fact497) (dec_true fact500) (dec_true fact502) (dec_true fact504) (dec_false fact505) (dec_true fact507) (dec_true fact510) (dec_true fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_true fact518) (dec_true fact520) (dec_false fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow409 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206656 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact524, realises409⟩
-- 00000000011111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness417 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises417 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  Core.mk_realises 3210752 (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_true fact536) (dec_true fact539) (dec_true fact540) (dec_true fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_true fact547) (dec_true fact548) (dec_false fact549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow417 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3210752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact550, realises417⟩
-- 00001000000101100001110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness436 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises436 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  Core.mk_realises 3696656 (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_true fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_true fact571) (dec_true fact572) (dec_false fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow436 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696656 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact574, realises436⟩
-- 10001000000101100001110: sum(khalimsky-line, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness437 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises437 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  Core.mk_realises 3696657 (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_false fact587) (dec_true fact588) (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_true fact595) (dec_true fact596) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow437 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact598, realises437⟩
-- 00000000111101100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness442 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact599, fact600, fact601, fact602, fact604, fact606, fact608, fact609, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact628, fact629, fact631, fact633, fact635, fact637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises442 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  Core.mk_realises 3698432 (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_false fact609) (dec_true fact611) (dec_true fact613) (dec_true fact615) (dec_true fact617) (dec_false fact619) (dec_true fact621) (dec_true fact623) (dec_false fact625) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_true fact631) (dec_true fact633) (dec_true fact635) (dec_false fact637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow442 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact639, realises442⟩
-- 10000001111101100001110: sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness443 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact640, fact641, fact642, fact643, fact603, fact605, fact607, fact644, fact610, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact645, fact646, fact630, fact632, fact634, fact636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises443 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  Core.mk_realises 3698561 (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_true fact644) (dec_true fact610) (dec_true fact612) (dec_true fact614) (dec_true fact616) (dec_false fact618) (dec_true fact620) (dec_true fact622) (dec_false fact624) (dec_false fact626) (dec_false fact645) (dec_false fact646) (dec_true fact630) (dec_true fact632) (dec_true fact634) (dec_false fact636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow443 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698561 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact638, realises443⟩
-- 00001000000111100001110: sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness446 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises446 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  Core.mk_realises 3700752 (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact658) (dec_true fact659) (dec_true fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact666) (dec_true fact667) (dec_true fact668) (dec_false fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow446 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact670, realises446⟩
-- 10001000000111100001110: product(cofinite-naturals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness447 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared01.fact542, Shared01.fact545, Shared01.fact535, Shared01.fact546, Shared01.fact532, Shared01.fact547, Shared01.fact541, Shared01.fact522, Shared01.fact538, Shared01.fact523, Shared01.fact525, Shared01.fact529, Shared01.fact527, Shared01.fact536, Shared01.fact528, Shared01.fact526, Shared01.fact537, Shared01.fact548, Shared01.fact533, Shared01.fact531, Shared01.fact534, Shared01.fact540, Shared01.fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises447 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  Core.mk_realises 3700753 (dec_true Shared01.fact542) (dec_false Shared01.fact545) (dec_false Shared01.fact535) (dec_false Shared01.fact546) (dec_true Shared01.fact532) (dec_false Shared01.fact547) (dec_false Shared01.fact541) (dec_false Shared01.fact522) (dec_false Shared01.fact538) (dec_false Shared01.fact523) (dec_false Shared01.fact525) (dec_true Shared01.fact529) (dec_true Shared01.fact527) (dec_true Shared01.fact536) (dec_true Shared01.fact528) (dec_false Shared01.fact526) (dec_false Shared01.fact537) (dec_false Shared01.fact548) (dec_false Shared01.fact533) (dec_true Shared01.fact531) (dec_true Shared01.fact534) (dec_true Shared01.fact540) (dec_false Shared01.fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow447 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700753 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact543, realises447⟩
-- 00000000011101110001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness474 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises474 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  Core.mk_realises 3730944 (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_true fact681) (dec_true fact682) (dec_false fact683) (dec_true fact684) (dec_true fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact691) (dec_true fact692) (dec_true fact693) (dec_false fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow474 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3730944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact695, realises474⟩
-- 10000001011101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness475 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises475 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  Core.mk_realises 3731073 (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact707) (dec_false fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_false fact712) (dec_true fact713) (dec_true fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_false fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow475 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact723, realises475⟩
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_true fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact747, realises488⟩
-- 10000000000111111001110: product(cofinite-naturals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness489 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact786, fact749, fact750, fact751, Shared02.fact779, Shared02.fact788, Shared02.fact785, Shared02.fact762, Shared02.fact783, Shared02.fact765, Shared02.fact767, Shared02.fact777, Shared02.fact772, Shared02.fact781, Shared02.fact774, Shared02.fact770, Shared02.fact769, fact752, fact753, Shared02.fact778, Shared02.fact780, Shared02.fact784, Shared02.fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises489 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  Core.mk_realises 3799041 (dec_true Shared02.fact786) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false Shared02.fact779) (dec_false Shared02.fact788) (dec_false Shared02.fact785) (dec_false Shared02.fact762) (dec_false Shared02.fact783) (dec_false Shared02.fact765) (dec_false Shared02.fact767) (dec_true Shared02.fact777) (dec_true Shared02.fact772) (dec_true Shared02.fact781) (dec_true Shared02.fact774) (dec_true Shared02.fact770) (dec_true Shared02.fact769) (dec_false fact752) (dec_false fact753) (dec_true Shared02.fact778) (dec_true Shared02.fact780) (dec_true Shared02.fact784) (dec_false Shared02.fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow489 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact787, realises489⟩
-- 00000000011111111001110: sum(nat-top-scott, sum(nat-upper-alexandrov, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness494 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact772, fact773, fact774, fact775, fact776, fact777, fact778⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises494 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  Core.mk_realises 3800576 (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_true fact776) (dec_true fact777) (dec_false fact778)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow494 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact779, realises494⟩
-- 10000001011111111001110: sum(nat-upper-alexandrov, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness495 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact697, fact780, fact781, fact782, fact489, fact491, fact493, fact706, fact496, fact499, fact501, fact503, fact538, fact506, fact509, fact511, fact771, fact783, fact784, fact690, fact517, fact519, fact521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises495 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  Core.mk_realises 3800705 (dec_true fact697) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_true fact706) (dec_false fact496) (dec_true fact499) (dec_true fact501) (dec_true fact503) (dec_true fact538) (dec_true fact506) (dec_true fact509) (dec_true fact511) (dec_true fact771) (dec_false fact783) (dec_false fact784) (dec_true fact690) (dec_true fact517) (dec_true fact519) (dec_false fact521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow495 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800705 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact523, realises495⟩
-- 00000000111111111001110: sum(nat-top-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness496 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact1057, Shared02.fact1060, Shared02.fact1051, Shared02.fact1062, Shared02.fact1048, Shared02.fact1063, Shared02.fact1056, Shared02.fact1038, Shared02.fact1054, Shared02.fact1039, Shared02.fact1041, Shared02.fact1046, Shared02.fact1044, Shared02.fact1052, Shared02.fact1045, Shared02.fact1043, fact785, Shared02.fact1066, fact786, Shared02.fact1047, Shared02.fact1049, Shared02.fact1055, Shared02.fact1040⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises496 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  Core.mk_realises 3800832 (dec_false Shared02.fact1057) (dec_false Shared02.fact1060) (dec_false Shared02.fact1051) (dec_false Shared02.fact1062) (dec_false Shared02.fact1048) (dec_false Shared02.fact1063) (dec_false Shared02.fact1056) (dec_false Shared02.fact1038) (dec_true Shared02.fact1054) (dec_true Shared02.fact1039) (dec_true Shared02.fact1041) (dec_true Shared02.fact1046) (dec_true Shared02.fact1044) (dec_true Shared02.fact1052) (dec_true Shared02.fact1045) (dec_true Shared02.fact1043) (dec_true fact785) (dec_false Shared02.fact1066) (dec_false fact786) (dec_true Shared02.fact1047) (dec_true Shared02.fact1049) (dec_true Shared02.fact1055) (dec_false Shared02.fact1040)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow496 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact1058, realises496⟩
-- 10000001111111111001110: nat-upper-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness497 : (TopologyByExample.TDSpace TopologyByExample.NatUpperSpace) ∧ (¬(T1Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace)) ∧ (¬(T2Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace) ∧ (CompactSpace TopologyByExample.NatUpperSpace) ∧ (LocallyCompactSpace TopologyByExample.NatUpperSpace) ∧ (PrespectralSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace)) ∧ (¬(Finite TopologyByExample.NatUpperSpace)) ∧ (Countable TopologyByExample.NatUpperSpace) ∧ (FirstCountableTopology TopologyByExample.NatUpperSpace) ∧ (SecondCountableTopology TopologyByExample.NatUpperSpace) ∧ (¬(BaireSpace TopologyByExample.NatUpperSpace)) := ⟨Shared03.fact791, Shared03.fact716, Shared03.fact702, Shared03.fact718, Shared03.fact215, Shared03.fact709, Shared03.fact710, Shared03.fact203, Shared03.fact1109, Shared03.fact1091, Shared03.fact1095, Shared03.fact205, Shared03.fact195, Shared03.fact204, Shared03.fact690, Shared03.fact1133, Shared03.fact194, Shared03.fact722, Shared03.fact699, Shared03.fact211, Shared03.fact784, Shared03.fact1113, Shared03.fact682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises497 : Core.studyRow (TopologyByExample.NatUpperSpace) = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  Core.mk_realises 3800961 (dec_true Shared03.fact791) (dec_false Shared03.fact716) (dec_false Shared03.fact702) (dec_false Shared03.fact718) (dec_false Shared03.fact215) (dec_false Shared03.fact709) (dec_false Shared03.fact710) (dec_true Shared03.fact203) (dec_true Shared03.fact1109) (dec_true Shared03.fact1091) (dec_true Shared03.fact1095) (dec_true Shared03.fact205) (dec_true Shared03.fact195) (dec_true Shared03.fact204) (dec_true Shared03.fact690) (dec_true Shared03.fact1133) (dec_true Shared03.fact194) (dec_false Shared03.fact722) (dec_false Shared03.fact699) (dec_true Shared03.fact211) (dec_true Shared03.fact784) (dec_true Shared03.fact1113) (dec_false Shared03.fact682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow497 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact255, realises497⟩
-- 00001000000101100000001: sum(product(cofinite-reals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness554 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises554 : Core.studyRow (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  Core.mk_realises 4220944 (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_true fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow554 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact810, realises554⟩
-- 10001000000101100000001: sum(omega-one, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness555 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises555 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  Core.mk_realises 4220945 (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_true fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow555 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact834, realises555⟩
-- 11001000000101100000001: sum(omega-one, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness556 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises556 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  Core.mk_realises 4220947 (dec_true fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_true fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow556 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact858, realises556⟩
-- 10000000000101110000001: closed-extension(sum(omega-one, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness636 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact859, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises636 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  Core.mk_realises 4253697 (dec_true fact859) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_false fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow636 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact883, realises636⟩
-- 00001000000101110000001: sum(omega-one, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness637 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises637 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  Core.mk_realises 4253712 (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow637 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact907, realises637⟩
-- 10001000000101110000001: sum(omega-one, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness638 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises638 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  Core.mk_realises 4253713 (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow638 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact931, realises638⟩
-- 11001000000101110000001: sum(omega-one, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness639 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) := ⟨fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises639 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  Core.mk_realises 4253715 (dec_true fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow639 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)), inferInstance, fact955, realises639⟩
-- 00000000000000010001001: closed-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness703 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises703 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  Core.mk_realises 4751360 (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow703 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact979, realises703⟩
-- 00000000000010010001001: closed-extension(open-extension(sum(johnstone-dcpo, nat-upper-closed-extension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness716 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact980, fact982, fact984, fact988, fact981, fact983, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1006, fact1007, fact1008, fact1004, fact1009, fact1010⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises716 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  Core.mk_realises 4755456 (dec_false fact980) (dec_false fact982) (dec_false fact984) (dec_false fact988) (dec_false fact981) (dec_false fact983) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1004) (dec_false fact1009) (dec_true fact1010)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow716 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))), inferInstance, fact1011, realises716⟩
-- 00000000000101100000101: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness780 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1022, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises780 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  Core.mk_realises 5269504 (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1022) (dec_false fact1024) (dec_true fact1025) (dec_false fact1026) (dec_true fact1027) (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow780 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1037, realises780⟩
-- 10000000000101100000101: sum(omega-one, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness781 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises781 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  Core.mk_realises 5269505 (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_false fact1050) (dec_true fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_true fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow781 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1061, realises781⟩
-- 00001000000101100000101: closed-extension(sum(product(omega-one, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness782 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1062, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises782 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  Core.mk_realises 5269520 (dec_false fact1062) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_true fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_false fact1085) (dec_true fact1086)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow782 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1087, realises782⟩
-- 10001000000101100000101: closed-extension(sum(omega-one, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness783 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1088, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises783 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  Core.mk_realises 5269521 (dec_true fact1088) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_false fact1101) (dec_true fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_true fact1111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow783 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1112, realises783⟩
-- 11001110000101100000101: product(omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness786 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1113, fact1114, fact1115, fact1116, Shared00.fact627, fact1118, fact1117, fact1119, fact1120, fact1021, fact1023, Shared00.fact624, Shared00.fact621, Shared00.fact628, Shared00.fact622, Shared00.fact620, Shared00.fact630, fact1121, fact1122, fact220, fact222, fact224, Shared00.fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises786 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  Core.mk_realises 5269619 (dec_true fact1113) (dec_true fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true Shared00.fact627) (dec_true fact1118) (dec_true fact1117) (dec_false fact1119) (dec_false fact1120) (dec_false fact1021) (dec_false fact1023) (dec_true Shared00.fact624) (dec_false Shared00.fact621) (dec_true Shared00.fact628) (dec_true Shared00.fact622) (dec_false Shared00.fact620) (dec_false Shared00.fact630) (dec_false fact1121) (dec_false fact1122) (dec_false fact220) (dec_true fact222) (dec_false fact224) (dec_true Shared00.fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow786 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269619 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact632, realises786⟩
-- 00000000000101110000101: sum(omega-one, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness849 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises849 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  Core.mk_realises 5302272 (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_false fact1144) (dec_true fact1145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow849 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1146, realises849⟩
-- 10000000000101110000101: sum(omega-one, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness850 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises850 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  Core.mk_realises 5302273 (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_false fact1159) (dec_true fact1160) (dec_true fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow850 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1170, realises850⟩
-- 00001000000101110000101: closed-extension(sum(omega-one, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness851 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1171, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises851 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  Core.mk_realises 5302288 (dec_false fact1171) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_true fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow851 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1195, realises851⟩
-- 10001000000101110000101: closed-extension(sum(omega-one, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness852 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1196, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises852 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  Core.mk_realises 5302289 (dec_true fact1196) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210) (dec_true fact1211) (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_false fact1218) (dec_true fact1219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow852 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1220, realises852⟩
-- 00001110000101110000101: sum(omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness853 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises853 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  Core.mk_realises 5302384 (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_true fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234) (dec_true fact1235) (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_true fact1243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow853 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1244, realises853⟩
-- 10000000000111110000101: open-extension(sum(omega-one, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness864 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1245, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises864 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  Core.mk_realises 5306369 (dec_true fact1245) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_true fact1258) (dec_true fact1259) (dec_true fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_true fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow864 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1269, realises864⟩
-- 10001110000111110000101: open-extension(omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness868 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne))) := ⟨fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises868 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)) = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  Core.mk_realises 5306481 (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_true fact1275) (dec_true fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_true fact1282) (dec_true fact1283) (dec_true fact1284) (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1291) (dec_true fact1292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow868 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.OmegaOne)), inferInstance, fact1293, realises868⟩
-- 11111110000101110100101: omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness885 : (TopologyByExample.TDSpace TopologyByExample.OmegaOne) ∧ (T1Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.OmegaOne) ∧ (T2Space TopologyByExample.OmegaOne) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOne) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne) ∧ (¬(CompactSpace TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace TopologyByExample.OmegaOne) ∧ (PrespectralSpace TopologyByExample.OmegaOne) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOne) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace TopologyByExample.OmegaOne) ∧ (¬(Finite TopologyByExample.OmegaOne)) ∧ (¬(Countable TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology TopologyByExample.OmegaOne) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOne)) ∧ (BaireSpace TopologyByExample.OmegaOne) := ⟨Shared00.fact314, Shared00.fact309, Shared00.fact319, Shared00.fact308, Shared00.fact332, Shared00.fact340, Shared00.fact338, Shared00.fact313, Shared00.fact336, Shared00.fact316, Shared00.fact315, Shared00.fact328, Shared00.fact321, Shared00.fact326, Shared00.fact327, Shared00.fact320, Shared00.fact335, Shared00.fact324, Shared00.fact333, Shared00.fact331, Shared00.fact334, Shared00.fact337, Shared00.fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises885 : Core.studyRow (TopologyByExample.OmegaOne) = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  Core.mk_realises 5433471 (dec_true Shared00.fact314) (dec_true Shared00.fact309) (dec_true Shared00.fact319) (dec_true Shared00.fact308) (dec_true Shared00.fact332) (dec_true Shared00.fact340) (dec_true Shared00.fact338) (dec_false Shared00.fact313) (dec_false Shared00.fact336) (dec_false Shared00.fact316) (dec_false Shared00.fact315) (dec_true Shared00.fact328) (dec_false Shared00.fact321) (dec_true Shared00.fact326) (dec_true Shared00.fact327) (dec_true Shared00.fact320) (dec_false Shared00.fact335) (dec_true Shared00.fact324) (dec_false Shared00.fact333) (dec_false Shared00.fact331) (dec_true Shared00.fact334) (dec_false Shared00.fact337) (dec_true Shared00.fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow885 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5433471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOne), inferInstance, Shared00.fact339, realises885⟩
-- 00000000001101010000111: closed-extension(sum(real-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness975 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises975 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  Core.mk_realises 7384064 (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_false fact1306) (dec_true fact1307) (dec_false fact1308) (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_true fact1315) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow975 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1317, realises975⟩
-- 00000000001111010000111: sum(unit-interval-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness987 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises987 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  Core.mk_realises 7388160 (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331) (dec_false fact1332) (dec_true fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_true fact1339) (dec_true fact1341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow987 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1342, realises987⟩
-- 00000000011101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness998 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1344, fact1345, fact1346, fact1347, fact1349, fact1351, fact1353, fact1355, fact1357, fact1359, fact1361, fact1363, fact1364, fact1366, fact1368, fact1370, fact1371, fact1372, fact1373, fact1375, fact1377, fact1379, fact1381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises998 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  Core.mk_realises 7400960 (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1349) (dec_false fact1351) (dec_false fact1353) (dec_false fact1355) (dec_false fact1357) (dec_true fact1359) (dec_true fact1361) (dec_true fact1363) (dec_false fact1364) (dec_true fact1366) (dec_true fact1368) (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1375) (dec_true fact1377) (dec_true fact1379) (dec_true fact1381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow998 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7400960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1383, realises998⟩
-- 00000000011111110000111: sum(power-nat-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1009 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1343, fact1384, fact1385, fact1386, fact1348, fact1350, fact1352, fact1354, fact1356, fact1358, fact1360, fact1362, fact1387, fact1365, fact1367, fact1369, fact1388, fact1389, fact1390, fact1374, fact1376, fact1378, fact1380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1009 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  Core.mk_realises 7405056 (dec_false fact1343) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1348) (dec_false fact1350) (dec_false fact1352) (dec_false fact1354) (dec_false fact1356) (dec_true fact1358) (dec_true fact1360) (dec_true fact1362) (dec_true fact1387) (dec_true fact1365) (dec_true fact1367) (dec_true fact1369) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1374) (dec_true fact1376) (dec_true fact1378) (dec_true fact1380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1009 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1382, realises1009⟩
-- 00001000000101100001111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1030 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1391, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1030 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  Core.mk_realises 7890960 (dec_false fact1391) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_false fact1406) (dec_true fact1407) (dec_true fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1030 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1417, realises1030⟩
-- 00001110111101100001111: sum(nat-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1040 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1040 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  Core.mk_realises 7892848 (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_false fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1040 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1441, realises1040⟩
-- 10001111111101100001111: product(khalimsky-line, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1042 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared02.fact837, Shared02.fact838, Shared02.fact833, Shared02.fact839, Shared02.fact830, Shared02.fact840, Shared02.fact836, Shared02.fact824, Shared02.fact834, Shared02.fact825, Shared02.fact827, Shared03.fact1011, Shared03.fact1005, Shared03.fact1024, Shared02.fact829, Shared03.fact1002, Shared03.fact1027, Shared02.fact841, Shared02.fact831, Shared03.fact1015, Shared02.fact832, Shared02.fact835, Shared02.fact826⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1042 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  Core.mk_realises 7892977 (dec_true Shared02.fact837) (dec_false Shared02.fact838) (dec_false Shared02.fact833) (dec_false Shared02.fact839) (dec_true Shared02.fact830) (dec_true Shared02.fact840) (dec_true Shared02.fact836) (dec_true Shared02.fact824) (dec_true Shared02.fact834) (dec_true Shared02.fact825) (dec_true Shared02.fact827) (dec_true Shared03.fact1011) (dec_false Shared03.fact1005) (dec_true Shared03.fact1024) (dec_true Shared02.fact829) (dec_false Shared03.fact1002) (dec_false Shared03.fact1027) (dec_false Shared02.fact841) (dec_false Shared02.fact831) (dec_true Shared03.fact1015) (dec_true Shared02.fact832) (dec_true Shared02.fact835) (dec_true Shared02.fact826)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1042 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892977 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact1038, realises1042⟩
-- 00001000000111100001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1045 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1442, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1045 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  Core.mk_realises 7895056 (dec_false fact1442) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_true fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1045 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1466, realises1045⟩
-- 00000000111111100001111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1054 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared00.fact952, Shared00.fact954, Shared00.fact948, Shared00.fact955, Shared00.fact945, Shared00.fact956, Shared00.fact951, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, Shared00.fact942, fact1475, Shared00.fact957, fact1476, Shared00.fact944, Shared00.fact947, Shared00.fact950, Shared00.fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1054 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  Core.mk_realises 7896832 (dec_false Shared00.fact952) (dec_false Shared00.fact954) (dec_false Shared00.fact948) (dec_false Shared00.fact955) (dec_false Shared00.fact945) (dec_false Shared00.fact956) (dec_false Shared00.fact951) (dec_false fact1467) (dec_true fact1468) (dec_true fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_false Shared00.fact942) (dec_false fact1475) (dec_false Shared00.fact957) (dec_false fact1476) (dec_true Shared00.fact944) (dec_true Shared00.fact947) (dec_true Shared00.fact950) (dec_true Shared00.fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1054 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared00.fact953, realises1054⟩
-- 00000000011101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1079 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact1477, fact1478, fact1479, fact1480, fact1482, fact1484, fact1486, fact1487, fact1489, fact1491, fact1493, fact1495, fact1497, fact1499, fact1501, fact1503, fact1505, fact1506, fact1507, fact1509, fact1511, fact1513, fact1515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1079 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  Core.mk_realises 7925248 (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1482) (dec_false fact1484) (dec_false fact1486) (dec_false fact1487) (dec_false fact1489) (dec_true fact1491) (dec_true fact1493) (dec_true fact1495) (dec_false fact1497) (dec_true fact1499) (dec_true fact1501) (dec_true fact1503) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1509) (dec_true fact1511) (dec_true fact1513) (dec_true fact1515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1079 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact1517, realises1079⟩
-- 10000001011101110001111: sum(khalimsky-line, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1080 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1518, fact1519, fact1520, fact1521, fact1481, fact1483, fact1485, fact1522, fact1488, fact1490, fact1492, fact1494, fact1496, fact1498, fact1500, fact1502, fact1504, fact1523, fact1524, fact1508, fact1510, fact1512, fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1080 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  Core.mk_realises 7925377 (dec_true fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1481) (dec_false fact1483) (dec_false fact1485) (dec_true fact1522) (dec_false fact1488) (dec_true fact1490) (dec_true fact1492) (dec_true fact1494) (dec_false fact1496) (dec_true fact1498) (dec_true fact1500) (dec_true fact1502) (dec_false fact1504) (dec_false fact1523) (dec_false fact1524) (dec_true fact1508) (dec_true fact1510) (dec_true fact1512) (dec_true fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1080 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925377 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1516, realises1080⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1525, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact1525) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1549, realises1099⟩
-- 10000000000111111001111: closed-extension(product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1100 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1550, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1100 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  Core.mk_realises 7993345 (dec_true fact1550) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1574, realises1100⟩
-- 00000000011111111001111: sum(nat-top-scott, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) := ⟨fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1106 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  Core.mk_realises 7994880 (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7994880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact1598, realises1106⟩
-- 10000001011111111001111: nat-upper-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1107 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (Countable (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) := ⟨fact696, fact424, fact426, fact428, fact124, fact431, fact433, fact705, fact129, fact498, fact438, fact440, fact537, fact443, fact508, fact137, fact770, fact448, fact450, fact142, fact453, fact455, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1107 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  Core.mk_realises 7995009 (dec_true fact696) (dec_false fact424) (dec_false fact426) (dec_false fact428) (dec_false fact124) (dec_false fact431) (dec_false fact433) (dec_true fact705) (dec_false fact129) (dec_true fact498) (dec_true fact438) (dec_true fact440) (dec_true fact537) (dec_true fact443) (dec_true fact508) (dec_true fact137) (dec_true fact770) (dec_false fact448) (dec_false fact450) (dec_true fact142) (dec_true fact453) (dec_true fact455) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace), inferInstance, fact147, realises1107⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
